call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 1 line=2 name=a buffer=1
edit g.zzz
call S()
edit f.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 1 line=2 name=a buffer=1
sign place 2 line=1 name=b buffer=2
bunload 1
call S()
edit f.zzz
call S()
bwipeout! 2
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 1 line=2 name=a buffer=1
set hidden
enew
call S()
bwipeout! 1
call S()
sign place 1 line=1 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 3 line=2 name=a buffer=1
sign place 3 line=4 name=a buffer=1
sign place 3 line=4 name=b buffer=1
sign place 3 line=4 name=b group=x buffer=1
call S()
sign place 3 line=1 name=b group=x buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 1 line=2 name=a buffer=1
sign place 1 line=2 name=a group=y buffer=1
sign place 2 line=2 name=b group=y buffer=1
call S()
sign unplace * group=y buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=Q priority=3
sign place 1 line=2 name=a buffer=1
call S()
sign define a text=W priority=9 texthl=Foo
call S()
sign undefine a
call S()
sign place 2 line=2 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_undefine('nosuch'))
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
echo Norm(sign_jump(1, '', 1))
call S()
sign define a text=XY
call S()
echo Norm(sign_jump(0, '', 1))
call S()
sign place 15 line=1 name=a group=* buffer=1
sign define c priority=0
echo Norm(sign_unplace('x', 5))
sign define f bad=1
echo Norm(sign_getdefined('zz'))
sign place 10 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 4 line=3 name=b group=g2 buffer=1
sign define z text=
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 7 line=1 name=b priority=3 buffer=1
sign jump 1
sign place 3 name=b buffer=1
call S()
sign define g texthl=
sign place 0 line=1 name=a buffer=1
call S()
sign place 2 line=2 name=b buffer=1
call S()
sign define 007 text=7
call S()
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
echo Norm(sign_placelist(3))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
echo NormP(sign_getplaced(1, 5))
sign unplace 5 buffer=1 x
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
call S()
sign place 2 line=2 name=b buffer=1
call S()
echo Norm(sign_unplace('*'))
call S()
sign define a text=
echo Norm(sign_undefine('nosuch'))
call S()
2
sign place 9 line=2 name=a
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 1 buffer=1
sign unplace * group=
call S()
sign place 10 name=a
call S()
sign place 13 line=2 name=a buffer=77
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
sign define
sign place 1 line=5 name=b buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define c linehl=Bar numhl=Baz culhl=Qux
echo Norm(sign_placelist(3))
sign place 21 line=1 name=c buffer=2
sign place 20 line=11 name=a buffer=1
call S()
sign define a text=
echo Norm(sign_unplace('x', 5))
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
call S()
sign unplace * group=g1 buffer=1
call S()
sign place buffer=1
sign define f bad=1
sign place 11 line=2 name=nosuch buffer=1
sign jump 1 group=g1 file=g.zzz
sign place 2 line=2 name=b buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define a text=ABC
call S()
echo Norm(sign_undefine(5))
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
call S()
sign place 6 line=1 name=a priority=50 buffer=1
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
echo Norm(sign_jump(1, 'grp', 1))
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
echo Norm(sign_jump(1, '', 99))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define b text=é texthl=Foo
sign place 15 line=1 name=a group=* buffer=1
sign define a text=
call S()
sign undefine b
echo Norm(sign_undefine())
call S()
echo Norm(sign_unplace(5))
sign place 4 line=1 name=c group=g1 buffer=1
call S()
sign place 3 line=5 name=c file=f.zzz
sign place 2 line=7 name=a buffer=1
call S()
echo NormP(sign_getplaced(1, {'lnum': 0}))
sign define 007 text=7
sign unplace 2 file=f.zzz
call S()
echo Norm(sign_getdefined('a'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place line=2 name=a
call S()
echo Norm(sign_place(3, '', 'a', 1))
call S()
echo NormP(sign_getplaced(1, {'lnum': 0}))
echo Norm(sign_unplace('', {'id': 0}))
sign define b text=中
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define c priority=20
sign place 13 line=2 name=a buffer=77
sign place 16 line=1 name=a group= buffer=1
call S()
sign unplace * buffer=2
sign place 20 line=11 name=a buffer=1
sign unplace group=g1
sign unplace 4 group=* buffer=1
echo NormP(sign_getplaced(1, {'lnum': 0}))
sign place 3 name=b buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign undefine a
sign unplace group=g1
call S()
echo Norm(sign_undefine(5))
sign place 4 line=1 name=c group=g1 buffer=1
call S()
sign undefine b
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
call S()
echo Norm(sign_undefine())
call S()
sign define e text=\\
echo NormP(sign_getplaced(1, {'id': 'x'}))
sign define d icon=x.png text=!
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define 007 text=7
call S()
sign define a text=XY
sign define c priority=0
call S()
echo Norm(sign_unplace(5))
echo NormP(sign_getplaced('', {'lnum': 3}))
echo Norm(sign_unplace('g1', {'id': 4}))
echo Norm(sign_place(0, '', 'a', 1, 'x'))
call S()
sign define h text=Z linehl=Cursor
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign place group=g1
call S()
echo Norm(sign_unplace('*', {'buffer': 1}))
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
sign define a text=\ X
call S()
sign place 3 name=a file=f.zzz
echo Norm(sign_unplace('*'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define f bad=1
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
call sign_define('fd', 'notdict')
sign place line=2 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
sign place 1 line=5 name=b buffer=1
call S()
sign define 0 text=0
sign list 007
sign place 4 line=3 name=a group=g1 file=f.zzz
echo Norm(sign_unplace('', {'buffer': 99}))
call S()
sign place group= buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define(5)
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
sign unplace 1 buffer=1
echo Norm(sign_place(0, '', 'a', 1, 'x'))
sign place 3 name=b buffer=1
call S()
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
call S()
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
call S()
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(99))
call S()
sign define a text=\ X
sign place 3 line=5 name=c file=f.zzz
call S()
sign unplace group=g1
call S()
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
call S()
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
sign define a text=ABC
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define(5)
sign define c priority=20
sign define 0 text=0
call S()
sign place 1 line=5 name=b buffer=1
call S()
echo Norm(sign_unplace('grp'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_placelist(3))
sign jump 1 group=g1 file=g.zzz
call S()
sign place 4 line=3 name=a group=g1 file=f.zzz
sign unplace
sign define a text=X\ 
sign define 007 text=7
sign place 2 line=7 name=a buffer=1
sign place 4 line=1 name=c group=g1 buffer=1
sign jump 3 buffer=1
call S()
sign define g texthl=
sign place line=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define e text=\t
call S()
call sign_define('fd', 'notdict')
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
sign place 21 line=1 name=c buffer=2
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign undefine b
sign place 7 line=1 name=b priority=3 buffer=1
sign jump 3 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 13 line=2 name=a buffer=77
call S()
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
sign place 7 line=1 name=b priority=3 buffer=1
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
sign unplace 1 buffer=1
sign place 9 line=2 name=a
echo Norm(sign_jump(1, '', 99))
sign place 9 line=2 name=a
echo Norm(sign_unplace(''))
call S()
call sign_define('', {})
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
call S()
sign jump 3 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
sign place 7 line=1 name=b priority=3 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_unplacelist(1))
call S()
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
echo NormP(sign_getplaced(99))
call sign_define([])
sign place 2 line=7 name=a buffer=1
sign place 15 line=1 name=a group=* buffer=1
call sign_define([])
sign define 007 text=7
sign define 007 text=7
sign place 5 line=99 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_undefine('nosuch'))
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
call S()
sign place 7 line=1 name=b priority=3 buffer=1
call S()
echo Norm(sign_jump(1, '', 1))
call sign_define('', {})
sign place 4 line=1 name=c group=g1 buffer=1
sign list nosuch
call S()
echo Norm(sign_place(3, '', 'a', 1))
call S()
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
echo Norm(sign_getdefined('a'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 2 group=g2 buffer=1
sign unplace 1 line=2
sign place line=2 name=a
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
call S()
sign define e text=\t
call S()
sign unplace 4 group=* buffer=1
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
call S()
sign place 13 line=2 name=a buffer=77
echo NormP(sign_getplaced(99))
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
sign define 007 text=7
sign place 017 line=3 name=a buffer=1
call sign_define('fd', 'notdict')
echo NormP(sign_getplaced(1, {'id': 'x'}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 5 line=99 name=a buffer=1
sign list a
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
sign place 2 line=2 name=b buffer=1
sign jump 1 buffer=1
sign define e text=\t
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 2 line=2 name=b buffer=1
sign place group=*
call S()
sign unplace 4 group=* buffer=1
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace('*'))
call S()
sign jump 1 file=f.zzz
echo Norm(sign_undefine('nosuch'))
sign place 20 line=11 name=a buffer=1
sign unplace *
call S()
echo Norm(sign_unplacelist(1))
call S()
echo Norm(sign_unplace('x', 5))
call S()
sign place 16 line=1 name=a group= buffer=1
echo NormP(sign_getplaced(1, {'group': '*'}))
echo Norm(sign_getdefined('a'))
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
sign define d icon=x.png text=!
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced('', {'lnum': 3}))
sign place 11 line=2 name=nosuch buffer=1
sign place 16 line=1 name=a group= buffer=1
call S()
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
sign define c priority=0
sign place 4 line=3 name=b group=g2 buffer=1
call S()
sign place group=zz
sign undefine
call S()
sign define a text=XY
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 5 line=99 name=a buffer=1
sign place 10 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 10 name=a
sign place 13 line=2 name=a buffer=77
sign place 3 name=b buffer=1
sign place 4 line=3 name=b group=g2 buffer=1
sign define h text=Z linehl=Cursor
sign place line=2 name=a
sign place 3 name=a file=f.zzz
call S()
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
sign define a text=X\ 
sign unplace 5 buffer=1 x
call sign_define('fd', 'notdict')
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace('*', {'buffer': 1}))
call S()
echo Norm(sign_unplace('', {'buffer': 99}))
echo Norm(sign_place(3, '', 'a', 1))
call S()
sign define f bad=1
sign place
sign place group=g1
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
call S()
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
sign place group=*
sign unplace 4 group=g1 buffer=1
call S()
sign unplace * group=g1 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 4 line=1 name=c group=g1 buffer=1
sign place 3 name=a file=f.zzz
echo Norm(sign_unplace(''))
call S()
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
sign define a text=ABC
echo Norm(sign_jump(1, '', 1))
sign place 6 line=1 name=a priority=50 buffer=1
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
call S()
call sign_define(5)
sign define a text=X
sign unplace 9 name=a
echo Norm(sign_getdefined('a'))
call S()
sign define c priority=20
sign place 3 line=5 name=c file=f.zzz
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 2 group=g2 buffer=1
call S()
sign place 15 line=1 name=a group=* buffer=1
echo NormP(sign_getplaced(99))
call S()
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 16 line=1 name=a group= buffer=1
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
call S()
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
sign place 2 line=2 name=b buffer=1
call S()
sign define f bad=1
sign place 20 line=11 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
sign place line=2 name=a
sign define 0 text=0
sign place buffer=9
sign place 6 line=1 name=a priority=50 buffer=1
sign place 15 line=1 name=a group=* buffer=1
sign define a text=
echo Norm(sign_place(3, '', 'a', 1))
echo Norm(sign_unplace('*', {'buffer': 1}))
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
sign unplace 4 group=g1 buffer=1
echo Norm(sign_undefine('fa'))
sign place 4 line=1 name=c group=g1 buffer=1
sign place 2 line=2 name=b buffer=1
call S()
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign define a text=XY
call S()
sign undefine nosuch
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, {'lnum': 0}))
sign unplace 3 group=g1 buffer=1
echo Norm(sign_unplace('*'))
echo NormP(sign_getplaced(99))
call S()
sign jump 1 name=a buffer=1
call S()
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
call sign_define('', {})
sign unplace * buffer=2
sign place group=*
sign place 1 line=5 name=b buffer=1
sign jump 3 buffer=1
call S()
sign place 7 line=1 name=b priority=3 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 7 line=1 name=b priority=3 buffer=1
call S()
sign jump 99 buffer=1
call S()
sign jump
echo Norm(sign_unplace('', {'id': 0}))
call S()
sign define 0 text=0
call S()
echo NormP(sign_getplaced(99))
call S()
sign place 16 line=1 name=a group= buffer=1
sign place 10 name=a
sign place 2 line=2 name=b buffer=1
call S()
sign unplace 99
sign undefine nosuch
call S()
echo Norm(sign_unplace('*', {'buffer': 1}))
sign unplace 4 group=* buffer=1
sign define c priority=0
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
sign place 1 line=5 name=b buffer=1
sign define g texthl=
call sign_define('', {})
sign place 0 line=1 name=a buffer=1
call S()
echo NormP(sign_getplaced(1, {'lnum': 2}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define h text=Z linehl=Cursor
echo NormP(sign_getplaced(1, 5))
sign place line=2 name=a
sign place 12 line=0 name=a buffer=1
sign define a text=X\ 
sign define e text=\\
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
call S()
sign define a text=X
sign define c priority=20
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 1 line=2 name=a file=f.zzz
call sign_define(5)
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
sign place 2 line=7 name=a buffer=1
sign place 12 line=0 name=a buffer=1
sign place 21 line=1 name=c buffer=2
call S()
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 10 name=a
echo Norm(sign_unplace('x', 5))
call S()
sign define f bad=1
sign place 1 line=5 name=b buffer=1
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
call S()
sign place 1 line=5 name=b buffer=1
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
call S()
sign place 21 line=1 name=c buffer=2
sign unplace 3 buffer=7
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place group=*
call S()
sign place 15 line=1 name=a group=* buffer=1
echo Norm(sign_jump(1, '', 1))
sign place 9 line=2 name=a
call S()
sign place 017 line=3 name=a buffer=1
call S()
echo Norm(sign_place(3, '', 'a', 1))
echo Norm(sign_jump(1, '', 99))
call S()
echo Norm(sign_unplace('g1', {'id': 4}))
call S()
sign place 10 name=a
sign define c priority=20
call S()
echo Norm(sign_getdefined('a'))
call S()
sign define b text=é texthl=Foo
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 017 line=3 name=a buffer=1
echo Norm(sign_undefine('nosuch'))
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
call S()
sign place 16 line=1 name=a group= buffer=1
sign define c linehl=Bar numhl=Baz culhl=Qux
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
sign place file=f.zzz
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
sign place 15 line=1 name=a group=* buffer=1
call S()
call sign_define([])
call S()
sign jump 99 buffer=1
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
sign place 7 line=1 name=b priority=3 buffer=1
sign place 16 line=1 name=a group= buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 12 line=0 name=a buffer=1
call S()
sign place 12 line=0 name=a buffer=1
echo Norm(sign_undefine(5))
sign define h text=Z linehl=Cursor
call S()
sign define a text=\ X
echo Norm(sign_place(3, '', 'a', 1))
sign place 0 line=1 name=a buffer=1
call S()
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
sign unplace 1 line=2
sign define c priority=0
sign place 2 line=2 name=b buffer=1
call S()
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(0, '', 'a', 1, 'x'))
sign place 3 name=b buffer=1
sign place 15 line=1 name=a group=* buffer=1
call S()
sign jump 2 group=g2 buffer=1
call S()
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
sign jump 2 group=g2 buffer=1
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
echo Norm(sign_unplace('', {'id': 0}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign list a
call S()
echo Norm(sign_unplacelist(1))
2
echo NormP(sign_getplaced('', {'lnum': 3}))
echo NormP(sign_getplaced(1, 5))
sign unplace 2 file=f.zzz
sign define b text=中
sign define a text=X\ 
sign place group=*
call S()
sign place group=g1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 16 line=1 name=a group= buffer=1
echo Norm(sign_getdefined('a'))
sign jump 1
sign place 4 line=1 name=c group=g1 buffer=1
sign unplace *
sign unplace 2 file=f.zzz
sign define 007 text=7
sign place 1 line=2 name=a file=f.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace('grp'))
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
echo Norm(sign_undefine(5))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define e text=\\
sign place 20 line=11 name=a buffer=1
call S()
sign define e text=\t
call S()
echo Norm(sign_unplace(5))
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
sign place 6 line=1 name=a priority=50 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define c priority=0
echo Norm(sign_unplace('g1', {'id': 4}))
echo Norm(sign_unplace(''))
call S()
sign place 13 line=2 name=a buffer=77
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 10 name=a
sign place 3 name=a file=f.zzz
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 2 line=2 name=b buffer=1
echo Norm(sign_unplace('', {'id': 0}))
call S()
sign place 2 line=2 name=b buffer=1
sign place group=* buffer=1
sign define
sign place 20 line=11 name=a buffer=1
echo Norm(sign_place(0, '', 'a', 1, 'x'))
sign define c text=>> priority=5
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
sign place buffer=9
call S()
echo Norm(sign_getdefined('zz'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, {'id': 'x'}))
echo Norm(sign_placelist(3))
call sign_define('', {})
sign define
sign place group=zz
sign define a text=ABC
call S()
sign unplace 5 buffer=1 x
sign define c priority=0
call S()
sign place 10 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 7 line=1 name=b priority=3 buffer=1
echo Norm(sign_undefine('nosuch'))
call S()
sign define a text=
sign place buffer=1
sign define c priority=0
sign jump
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
sign list a
call S()
sign jump 99 buffer=1
call S()
sign jump 2 group=g2 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace('*', {'buffer': 1}))
sign place 9 line=2 name=a
call S()
sign define c linehl=Bar numhl=Baz culhl=Qux
sign place buffer=1
sign define 007 text=7
call S()
sign place file=f.zzz
sign place 20 line=11 name=a buffer=1
sign place 11 line=2 name=nosuch buffer=1
sign place 3 name=a file=f.zzz
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace * buffer=2
call S()
sign place 1 line=2 name=a file=f.zzz
call S()
sign jump 1 name=a buffer=1
call S()
sign unplace 1 buffer=1
call S()
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
sign place 0 line=1 name=a buffer=1
sign jump 99 buffer=1
sign define e text=\t
sign place group=g1 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace('x', 5))
call S()
sign unplace 3 buffer=7
echo NormP(sign_getplaced(1, {'id': 'x'}))
call S()
sign define a text=XY
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
call S()
echo Norm(sign_undefine(5))
echo Norm(sign_undefine())
call S()
echo Norm(sign_undefine('fa'))
sign place 13 line=2 name=a buffer=77
call S()
echo Norm(sign_unplacelist(1))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
echo Norm(sign_jump(1, 'grp', 1))
echo Norm(sign_jump(1, 'grp', 1))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place group=g1
call S()
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 1 file=f.zzz
sign jump 1 group=g1
echo Norm(sign_getdefined('zz'))
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
call S()
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
sign place 4 line=1 name=c group=g1 buffer=1
echo Norm(sign_placelist(3))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define e text=\t
sign place 3 name=a file=f.zzz
sign unplace 3 group=g1 buffer=1
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(3, '', 'a', 1))
sign place 11 line=2 name=nosuch buffer=1
sign undefine a
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
sign define d icon=x.png text=!
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace 9 name=a
sign place 10 name=a
sign define 0 text=0
call S()
sign place 017 line=3 name=a buffer=1
echo Norm(sign_jump(1, '', 99))
call S()
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
call S()
sign place 3 name=b buffer=1
call S()
sign define c text=>> priority=5
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_placelist(3))
sign define f bad=1
call S()
echo Norm(sign_jump(1, '', 99))
sign place 2 line=2 name=b buffer=1
call S()
sign define a text=XY
sign jump 1 group=g1
call S()
sign place 1 line=2 name=a file=f.zzz
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
call S()
sign place 14 line=2 name=a file=nosuch.zzz
echo Norm(sign_unplace('*', {'buffer': 1}))
call S()
sign place buffer=1
echo Norm(sign_getdefined('zz'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define h text=Z linehl=Cursor
sign define a text=\ X
call S()
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
sign unplace * group=* buffer=1
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
echo Norm(sign_jump(0, '', 1))
sign define
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
call S()
echo Norm(sign_jump(1, '', 1))
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
call S()
sign place 4 line=3 name=a group=g1 file=f.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 21 line=1 name=c buffer=2
sign jump
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 8 group=g1 buffer=2
call S()
sign place 1 line=2 name=a file=f.zzz
sign place 0 line=1 name=a buffer=1
echo NormP(sign_getplaced(1, {'lnum': 0}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 6 line=1 name=a priority=50 buffer=1
call S()
call sign_define('', {})
call S()
sign define
call S()
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
sign define 007 text=7
call S()
sign place 14 line=2 name=a file=nosuch.zzz
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
sign place 16 line=1 name=a group= buffer=1
sign define c priority=20
sign place 16 line=1 name=a group= buffer=1
sign place 3 name=b buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place name=a
sign place group=* buffer=1
call S()
echo Norm(sign_place(0, '', 'a', 1, 'x'))
sign place 6 line=1 name=a priority=50 buffer=1
sign place 16 line=1 name=a group= buffer=1
call S()
echo NormP(sign_getplaced(1, {'group': '*'}))
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
call S()
sign unplace 1 line=2
sign place group=* buffer=1
call S()
sign place 3 name=b buffer=1
call S()
sign define a text=XY
sign jump 2 group=g2 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 3 name=b buffer=1
sign undefine c
echo Norm(sign_unplace(5))
sign place 14 line=2 name=a file=nosuch.zzz
sign unplace 1
echo NormP(sign_getplaced(1, {'lnum': 2}))
call S()
echo NormP(sign_getplaced('', {'lnum': 3}))
sign place 017 line=3 name=a buffer=1
sign place 21 line=1 name=c buffer=2
call sign_define(5)
sign place 1 line=2 name=a file=f.zzz
sign place 2 line=7 name=a buffer=1
call S()
sign place 20 line=11 name=a buffer=1
sign place 20 line=11 name=a buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 017 line=3 name=a buffer=1
echo Norm(sign_unplace('', {'buffer': 99}))
sign define e text=\\
sign place 13 line=2 name=a buffer=77
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
sign define g texthl=
call sign_define('fd', 'notdict')
call S()
echo NormP(sign_getplaced('', {'lnum': 3}))
call S()
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
echo Norm(sign_placelist(3))
call S()
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
call S()
sign define z text=
sign define a text=X\ 
sign place 0 line=1 name=a buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace * group=* buffer=1
sign unplace * group=* buffer=1
echo NormP(sign_getplaced(1, {'lnum': 2}))
sign place 2 line=2 name=b buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place name=a
echo Norm(sign_unplace(''))
sign define a text=X
echo Norm(sign_undefine('fa'))
sign place 4 line=3 name=a group=g1 file=f.zzz
sign unplace 4 group=* buffer=1
call S()
sign undefine b
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
sign unplace *
sign define f bad=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define 0 text=0
call S()
echo NormP(sign_getplaced('', {'lnum': 3}))
sign unplace * group=
echo Norm(sign_unplace('g1', {'id': 4}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 5 line=99 name=a buffer=1
call S()
sign place 6 line=1 name=a priority=50 buffer=1
echo Norm(sign_jump(0, '', 1))
sign place 1 line=2 name=a file=f.zzz
echo Norm(sign_unplace('grp'))
sign place 10 name=a
sign define f bad=1
echo Norm(sign_undefine())
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 20 line=11 name=a buffer=1
echo Norm(sign_undefine(5))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
call S()
echo Norm(sign_getdefined('a'))
sign place 16 line=1 name=a group= buffer=1
call S()
sign place 3 name=b buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, {'id': 'x'}))
call S()
echo Norm(sign_unplace('grp'))
call S()
echo NormP(sign_getplaced(1, {'id': 'x'}))
call S()
sign place 11 line=2 name=nosuch buffer=1
sign place 10 name=a
call S()
sign place 3 line=5 name=c file=f.zzz
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
sign unplace 9 name=a
echo Norm(sign_undefine(5))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define a text=\ X
echo Norm(sign_getdefined('zz'))
call S()
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define('', {})
sign jump 1 group=g1 file=g.zzz
call S()
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
echo NormP(sign_getplaced(99))
sign define c priority=0
sign place 2 line=2 name=b buffer=1
call S()
sign jump 1 file=f.zzz
sign jump 1 file=f.zzz
echo Norm(sign_unplace(5))
call S()
echo NormP(sign_getplaced(1, {'id': 3}))
call S()
echo NormP(sign_getplaced('', {'lnum': 3}))
sign place 017 line=3 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define d icon=x.png text=!
call S()
sign place 2 line=7 name=a buffer=1
sign define a
echo Norm(sign_unplace(''))
call S()
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
echo Norm(sign_jump(0, '', 1))
echo Norm(sign_undefine('fa'))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place
sign place 1 line=2 name=a file=f.zzz
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 5 line=99 name=a buffer=1
call S()
sign define a text=XY
sign define a text=X\ 
call S()
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
call S()
sign list nosuch
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, 5))
call S()
echo Norm(sign_unplace('x', 5))
call S()
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
sign place 4 line=1 name=c group=g1 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, 5))
sign place 4 line=1 name=c group=g1 buffer=1
sign place 4 line=3 name=a group=g1 file=f.zzz
call S()
sign define b text=中
sign place 12 line=0 name=a buffer=1
call S()
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
sign place 5 line=99 name=a buffer=1
call S()
echo Norm(sign_unplace(''))
sign place 21 line=1 name=c buffer=2
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
sign place group=g1 buffer=1
call S()
sign define b text=中
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_getdefined('zz'))
call S()
echo NormP(sign_getplaced(1, {'lnum': 0}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 4 line=3 name=b group=g2 buffer=1
call S()
sign place 0 line=1 name=a buffer=1
call sign_define(5)
call sign_define('fd', 'notdict')
call sign_define([])
sign place 14 line=2 name=a file=nosuch.zzz
call S()
call sign_define(5)
echo Norm(sign_undefine('fa'))
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign place line=2 name=a
call S()
sign define z text=
sign jump 1 name=a buffer=1
call S()
sign define c linehl=Bar numhl=Baz culhl=Qux
sign place group=zz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define
call S()
sign jump 1 group=g1
sign place 11 line=2 name=nosuch buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 3 name=a file=f.zzz
sign place 6 line=1 name=a priority=50 buffer=1
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
call S()
sign place 4 line=3 name=a group=g1 file=f.zzz
call S()
sign place 11 line=2 name=nosuch buffer=1
sign jump 1
sign place 13 line=2 name=a buffer=77
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign list nosuch
call S()
sign place group=g1 buffer=1
sign place 9 line=2 name=a
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign place 16 line=1 name=a group= buffer=1
sign place 1 line=5 name=b buffer=1
sign place 14 line=2 name=a file=nosuch.zzz
sign place 4 line=1 name=c group=g1 buffer=1
echo NormP(sign_getplaced(1, {'id': 'x'}))
call S()
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
sign place 3 line=5 name=c file=f.zzz
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
echo Norm(sign_undefine(5))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_getdefined('a'))
sign place 4 line=1 name=c group=g1 buffer=1
call S()
sign place 017 line=3 name=a buffer=1
call S()
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
sign place 10 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 15 line=1 name=a group=* buffer=1
sign define 0 text=0
sign define 007 text=7
call S()
sign place 3 name=b buffer=1
echo NormP(sign_getplaced(99))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace(''))
call S()
sign jump 1
sign place 13 line=2 name=a buffer=77
sign place 4 line=3 name=b group=g2 buffer=1
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
call S()
sign place 3 line=5 name=c file=f.zzz
call S()
sign place 3 name=a file=f.zzz
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign undefine b
call S()
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
sign define e text=\\
sign place 3 name=b buffer=1
sign list a
sign place 5 line=99 name=a buffer=1
sign place group=* buffer=1
call S()
echo Norm(sign_undefine(5))
sign place 1 line=2 name=a file=f.zzz
echo Norm(sign_undefine(5))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define b text=中
call S()
sign unplace 4 group=g1 buffer=1
sign define a text=XY
sign define c linehl=Bar numhl=Baz culhl=Qux
sign define a text=ABC
call S()
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
echo NormP(sign_getplaced(1, {'lnum': 2}))
call S()
sign place 7 line=1 name=b priority=3 buffer=1
sign place group=*
call S()
2
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 14 line=2 name=a file=nosuch.zzz
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
echo Norm(sign_undefine('nosuch'))
echo Norm(sign_unplace('g1', {'id': 4}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
call S()
sign place group= buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace('grp'))
sign jump 2 group=g2 buffer=1
call S()
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
sign place 21 line=1 name=c buffer=2
sign unplace group=* buffer=1
echo Norm(sign_getdefined('a'))
echo Norm(sign_unplacelist(1))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 10 name=a
call S()
sign unplace 5 buffer=1 x
sign place 4 line=1 name=c group=g1 buffer=1
sign place 3 name=b buffer=1
echo NormP(sign_getplaced(1, {'lnum': 0}))
sign define c text=>> priority=5
sign unplace group=g1
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
call S()
sign place buffer=9
sign unplace * group=g1 buffer=1
sign place 10 name=a
echo NormP(sign_getplaced(1, 5))
sign place 21 line=1 name=c buffer=2
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define(5)
sign unplace * buffer=1
sign define 007 text=7
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 21 line=1 name=c buffer=2
sign place line=2 name=a
echo Norm(sign_unplace('', {'buffer': 99}))
call S()
sign define a text=
sign place 16 line=1 name=a group= buffer=1
echo Norm(sign_unplace('', {'buffer': 99}))
sign place 15 line=1 name=a group=* buffer=1
call S()
sign place 12 line=0 name=a buffer=1
echo NormP(sign_getplaced(1, {'lnum': 2}))
call S()
echo Norm(sign_jump(1, 'grp', 1))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_undefine('fa'))
call S()
sign define h text=Z linehl=Cursor
sign list
echo NormP(sign_getplaced(1, {'id': 3}))
call S()
sign unplace * group=g1 buffer=1
normal! 5G
sign define a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplacelist(1))
call S()
echo NormP(sign_getplaced(99))
call S()
sign place 15 line=1 name=a group=* buffer=1
sign place 3 name=a file=f.zzz
call S()
sign place 9 line=2 name=a
sign define h text=Z linehl=Cursor
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign place 3 line=5 name=c file=f.zzz
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=\ X
call S()
echo Norm(sign_undefine())
call S()
sign unplace
call S()
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
sign undefine nosuch
sign define a text=X\ 
sign place 5 line=99 name=a buffer=1
sign place line=1
call S()
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
call S()
sign place 6 line=1 name=a priority=50 buffer=1
sign define a text=ABC
sign define a text=X
sign place 1 line=5 name=b buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign unplace * buffer=1
call S()
sign define g texthl=
call S()
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
sign place 11 line=2 name=nosuch buffer=1
sign place name=a
sign unplace 2 file=f.zzz
call S()
echo Norm(sign_jump(1, '', 1))
sign place line=1
sign place line=2 name=a
sign unplace 2 file=f.zzz
echo Norm(sign_getdefined('zz'))
echo NormP(sign_getplaced(99))
sign define 0 text=0
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 1 line=2 name=a file=f.zzz
sign undefine a
call S()
echo NormP(sign_getplaced(1, {'group': '*'}))
echo Norm(sign_jump(0, '', 1))
sign define
sign place 6 line=1 name=a priority=50 buffer=1
sign place 9 line=2 name=a
echo Norm(sign_unplacelist(1))
sign define z text=
call S()
sign place 0 line=1 name=a buffer=1
sign place 6 line=1 name=a priority=50 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place line=1
sign define c text=>> priority=5
call S()
call sign_define([])
echo NormP(sign_getplaced(99))
sign place 3 name=b buffer=1
sign place file=f.zzz
sign place 2 line=2 name=b buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_undefine('fa'))
call sign_define('fd', 'notdict')
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
sign place 5 line=99 name=a buffer=1
sign place file=f.zzz
call S()
sign list a
sign place 6 line=1 name=a priority=50 buffer=1
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
sign place 15 line=1 name=a group=* buffer=1
call S()
sign place 4 line=3 name=a group=g1 file=f.zzz
sign place 9 line=2 name=a
sign place file=f.zzz
sign place 13 line=2 name=a buffer=77
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 11 line=2 name=nosuch buffer=1
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
sign define a
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
call S()
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
echo NormP(sign_getplaced(1, {'id': 'x'}))
echo Norm(sign_jump(1, 'grp', 1))
echo Norm(sign_undefine('nosuch'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define b text=中
call S()
echo Norm(sign_undefine())
sign place 3 name=b buffer=1
call S()
sign place buffer=9
call S()
echo Norm(sign_unplace('*'))
echo Norm(sign_undefine(5))
sign define 007 text=7
sign place 017 line=3 name=a buffer=1
call S()
sign define
sign define e text=\t
call S()
echo Norm(sign_unplace('x', 5))
sign unplace * group=* buffer=1
sign place 4 line=3 name=b group=g2 buffer=1
echo Norm(sign_place(0, '', 'a', 1, 'x'))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define c priority=0
2
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
sign define a text=ABC
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
call S()
call sign_define(5)
call S()
echo NormP(sign_getplaced(99))
sign place line=2 name=a
sign place 15 line=1 name=a group=* buffer=1
sign place 4 line=3 name=b group=g2 buffer=1
call S()
sign unplace * group=* buffer=1
call S()
echo NormP(sign_getplaced('', {'lnum': 3}))
call S()
sign place line=2 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place group=* buffer=1
call sign_define('', {})
sign place 0 line=1 name=a buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_placelist(3))
call S()
sign place line=2 name=a
sign place 14 line=2 name=a file=nosuch.zzz
call S()
sign place group=zz
sign place 3 line=5 name=c file=f.zzz
call S()
echo Norm(sign_unplace(5))
echo NormP(sign_getplaced(1, {'id': 3}))
echo NormP(sign_getplaced(1, {'id': 3}))
sign define d icon=x.png text=!
sign define b text=é texthl=Foo
call S()
2
sign define f bad=1
sign define z text=
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 0 line=1 name=a buffer=1
sign place 017 line=3 name=a buffer=1
echo Norm(sign_getdefined('a'))
sign define c linehl=Bar numhl=Baz culhl=Qux
call sign_define('', {})
call S()
sign place
call S()
sign unplace group=g1
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
call S()
echo NormP(sign_getplaced('', {'lnum': 3}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place line=2 name=a
sign place 1 line=2 name=a file=f.zzz
call S()
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
echo Norm(sign_place(0, '', 'a', 1, 'x'))
sign jump 1 file=f.zzz
sign undefine a
call S()
call sign_define('fd', 'notdict')
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
echo Norm(sign_jump(1, 'grp', 1))
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
echo Norm(sign_unplace(''))
call S()
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
call S()
sign place line=2 name=a
sign place 14 line=2 name=a file=nosuch.zzz
echo Norm(sign_getdefined('a'))
echo Norm(sign_unplace('', {'id': 0}))
echo Norm(sign_unplace('g1', {'id': 4}))
call S()
sign unplace 2 file=f.zzz
sign define z text=
sign define a text=\ X
call S()
echo Norm(sign_getdefined('zz'))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define 007 text=7
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
echo NormP(sign_getplaced(1, 5))
sign unplace 1 line=2
echo Norm(sign_unplace(''))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define c priority=0
sign define g texthl=
call S()
echo Norm(sign_jump(0, '', 1))
sign place 4 line=3 name=a group=g1 file=f.zzz
echo NormP(sign_getplaced(99))
sign place 4 line=1 name=c group=g1 buffer=1
sign define 007 text=7
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define a text=XY
sign unplace 1 buffer=1
call S()
sign place 1 line=5 name=b buffer=1
sign place 9 line=2 name=a
2
sign place buffer=9
call S()
sign place 3 line=5 name=c file=f.zzz
call S()
sign place 14 line=2 name=a file=nosuch.zzz
call S()
sign place 21 line=1 name=c buffer=2
sign place 1 line=5 name=b buffer=1
sign place 3 line=5 name=c file=f.zzz
call S()
sign define 0 text=0
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace 1 line=2
sign define
call S()
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
echo Norm(sign_unplace('', {'id': 0}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define z text=
sign list
sign define b text=中
sign place 3 line=5 name=c file=f.zzz
sign unplace 9 name=a
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
sign define a text=X\ 
sign place 12 line=0 name=a buffer=1
echo Norm(sign_undefine('nosuch'))
sign unplace 4 group=g1 buffer=1
call S()
sign place 7 line=1 name=b priority=3 buffer=1
echo Norm(sign_undefine('nosuch'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
call S()
sign place 9 line=2 name=a
echo Norm(sign_unplace('', {'buffer': 99}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace('g1', {'id': 4}))
sign place 11 line=2 name=nosuch buffer=1
echo NormP(sign_getplaced('', {'lnum': 3}))
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
call S()
echo Norm(sign_undefine())
call S()
sign jump 3 buffer=1
echo NormP(sign_getplaced(1, {'lnum': 2}))
sign jump 3 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 2 line=2 name=b buffer=1
sign list 007
sign define h text=Z linehl=Cursor
call S()
sign place 15 line=1 name=a group=* buffer=1
sign place 017 line=3 name=a buffer=1
sign place 6 line=1 name=a priority=50 buffer=1
echo Norm(sign_place(0, '', 'a', 1, 'x'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
call S()
sign place group=g1 buffer=1
sign jump 99 buffer=1
sign place 1 line=5 name=b buffer=1
call S()
sign define a text=
echo NormP(sign_getplaced(1, {'lnum': 2}))
sign place 1 line=5 name=b buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define('', {})
echo Norm(sign_undefine(5))
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
call S()
sign place 20 line=11 name=a buffer=1
sign define b text=é texthl=Foo
sign place 7 line=1 name=b priority=3 buffer=1
sign define a text=ABC
sign define a text=\ X
sign define e text=\t
call S()
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
call sign_define('fd', 'notdict')
sign define g texthl=
sign define a text=ABC
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 11 line=2 name=nosuch buffer=1
call S()
sign define z text=
call S()
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
call S()
echo Norm(sign_undefine(5))
sign unplace 1 line=2
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define b text=中
echo Norm(sign_placelist(3))
sign place line=2 name=a
sign place line=2 name=a
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
sign place group= buffer=1
sign jump 1 buffer=1
sign place group=zz
sign define c priority=20
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 3 name=a file=f.zzz
echo Norm(sign_unplace('x', 5))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=ABC
call S()
echo Norm(sign_place(3, '', 'a', 1))
echo Norm(sign_jump(0, '', 1))
sign place 3 name=a file=f.zzz
call S()
echo Norm(sign_undefine('fa'))
sign place group=zz
echo Norm(sign_place(3, '', 'a', 1))
call S()
sign define z text=
call S()
echo Norm(sign_getdefined('a'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
echo Norm(sign_unplace(''))
call S()
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
echo NormP(sign_getplaced(1, 5))
sign place 4 line=3 name=a group=g1 file=f.zzz
echo Norm(sign_unplacelist(1))
call S()
echo Norm(sign_placelist(3))
sign place
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo NormP(sign_getplaced('', {'lnum': 3}))
sign define h text=Z linehl=Cursor
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
sign place group=g1 buffer=1
echo NormP(sign_getplaced(1, 5))
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(3, '', 'a', 1))
call S()
sign place 20 line=11 name=a buffer=1
sign place line=2 name=a
echo Norm(sign_getdefined('zz'))
sign define d icon=x.png text=!
call S()
echo NormP(sign_getplaced(1, {'id': 'x'}))
sign place 10 name=a
sign place 1 line=2 name=a file=f.zzz
sign place 4 line=3 name=b group=g2 buffer=1
call S()
call sign_define('fd', 'notdict')
echo Norm(sign_unplace(5))
call S()
sign unplace *
sign place 10 name=a
sign list a
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define b text=中
call S()
sign define 007 text=7
sign place 5 line=99 name=a buffer=1
call S()
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
sign list a
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
sign define c text=>> priority=5
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
echo NormP(sign_getplaced(1, {'lnum': 2}))
sign place 21 line=1 name=c buffer=2
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, {'id': 'x'}))
sign jump 1 buffer=1
call S()
sign place 16 line=1 name=a group= buffer=1
echo Norm(sign_unplace('*'))
normal! 5G
call S()
echo Norm(sign_unplace('g1', {'id': 4}))
call S()
sign place 16 line=1 name=a group= buffer=1
sign list a
call S()
call sign_define(5)
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_placelist(3))
sign define b text=é texthl=Foo
echo Norm(sign_unplace('*', {'buffer': 1}))
echo Norm(sign_unplace('*'))
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign undefine
sign place 4 line=3 name=a group=g1 file=f.zzz
sign define b text=é texthl=Foo
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
normal! 5G
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define(5)
sign define
call S()
sign define f bad=1
call S()
sign place 9 line=2 name=a
call S()
sign unplace 4 group=* buffer=1
sign jump 1 name=a buffer=1
sign unplace 3 buffer=7
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
call S()
sign define a
call S()
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
call S()
call sign_define('fd', 'notdict')
sign define 0 text=0
call S()
sign jump 8 group=g1 buffer=2
echo Norm(sign_unplace('grp'))
sign define a text=XY
echo Norm(sign_unplace('*', {'buffer': 1}))
sign place 5 line=99 name=a buffer=1
sign list 007
sign place 4 line=3 name=a group=g1 file=f.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define c text=>> priority=5
sign define z text=
sign place 4 line=1 name=c group=g1 buffer=1
sign jump 1 group=g1
call S()
call sign_define(5)
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
call S()
sign define a text=X\ 
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
sign unplace 4 group=g1 buffer=1
echo NormP(sign_getplaced(1, 5))
call S()
sign place 5 line=99 name=a buffer=1
call S()
echo NormP(sign_getplaced(1, {'id': 'x'}))
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
echo Norm(sign_undefine(5))
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
call S()
sign place buffer=9
call S()
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
sign unplace 4 group=g1 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define c text=>> priority=5
call S()
sign jump
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 11 line=2 name=nosuch buffer=1
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
sign place name=a
call S()
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
sign jump 1 group=g1 file=g.zzz
sign define e text=\\
call sign_define('', {})
call S()
echo Norm(sign_unplacelist(1))
sign place group=* buffer=1
echo Norm(sign_unplace('x', 5))
echo Norm(sign_getdefined('a'))
sign define 007 text=7
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define d icon=x.png text=!
call S()
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
call S()
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 20 line=11 name=a buffer=1
call S()
sign jump 8 group=g1 buffer=2
echo Norm(sign_getdefined('zz'))
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 2 line=2 name=b buffer=1
echo Norm(sign_unplace('x', 5))
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
sign place 2 line=2 name=b buffer=1
call S()
echo Norm(sign_unplace('', {'id': 0}))
sign place 13 line=2 name=a buffer=77
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_jump(1, 'grp', 1))
echo Norm(sign_undefine())
call S()
sign undefine c
echo NormP(sign_getplaced(1, {'group': '*'}))
sign place 16 line=1 name=a group= buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 4 line=1 name=c group=g1 buffer=1
sign place 1 line=5 name=b buffer=1
call S()
sign define
sign undefine a
sign list nosuch
sign define f bad=1
echo Norm(sign_getdefined('a'))
sign place 5 line=99 name=a buffer=1
sign place 1 line=5 name=b buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define e text=\t
call S()
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
sign define a text=XY
sign place 5 line=99 name=a buffer=1
sign place 7 line=1 name=b priority=3 buffer=1
echo Norm(sign_unplace('*'))
sign define a text=X\ 
sign define c linehl=Bar numhl=Baz culhl=Qux
sign place group=g1 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
sign define c priority=20
sign define f bad=1
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
call S()
echo NormP(sign_getplaced(99))
sign define g texthl=
sign unplace 2 file=f.zzz
sign undefine c
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define a text=ABC
call S()
sign define a text=\ X
sign define a text=ABC
call sign_define([])
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
sign unplace 4 group=* buffer=1
sign place 9 line=2 name=a
echo Norm(sign_unplace(5))
sign unplace 4 group=* buffer=1
sign place 4 line=1 name=c group=g1 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 4 line=3 name=a group=g1 file=f.zzz
call S()
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
sign define c linehl=Bar numhl=Baz culhl=Qux
sign place line=2 name=a
sign unplace 3 buffer=7
call S()
sign place 2 line=2 name=b buffer=1
call S()
sign define c priority=20
call S()
sign define b text=é texthl=Foo
call S()
sign undefine c
echo Norm(sign_place(3, '', 'a', 1))
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
echo NormP(sign_getplaced(1, {'id': 'x'}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
call S()
echo NormP(sign_getplaced(1, {'id': 3}))
sign place 16 line=1 name=a group= buffer=1
call S()
echo NormP(sign_getplaced('', {'lnum': 3}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define([])
sign define a text=
sign place 4 line=1 name=c group=g1 buffer=1
call S()
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
call S()
echo Norm(sign_jump(1, 'grp', 1))
sign place group=zz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
echo Norm(sign_getdefined('zz'))
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
echo NormP(sign_getplaced(99))
call S()
echo Norm(sign_place(0, '', 'a', 1, 'x'))
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign place 15 line=1 name=a group=* buffer=1
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
call S()
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
call S()
echo Norm(sign_getdefined('a'))
call S()
echo Norm(sign_jump(1, 'grp', 1))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace('grp'))
sign place
echo NormP(sign_getplaced(99))
call S()
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
call S()
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
sign place line=2 name=a
sign unplace group=g1
call S()
sign place 20 line=11 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_placelist(3))
echo Norm(sign_undefine('nosuch'))
sign place 0 line=1 name=a buffer=1
normal! 5G
call S()
echo Norm(sign_getdefined('zz'))
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
echo Norm(sign_unplace('g1', {'id': 4}))
sign define c priority=20
echo Norm(sign_unplace('g1', {'id': 4}))
sign unplace 1
call S()
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 0 line=1 name=a buffer=1
sign define z text=
sign place 2 line=7 name=a buffer=1
call S()
sign unplace 9 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 20 line=11 name=a buffer=1
sign define d icon=x.png text=!
sign place 5 line=99 name=a buffer=1
sign unplace 2 file=f.zzz
sign define a text=XY
echo NormP(sign_getplaced(99))
sign place 0 line=1 name=a buffer=1
call S()
sign define c priority=0
call S()
echo Norm(sign_place(0, '', 'a', 1, 'x'))
call S()
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo NormP(sign_getplaced(1, 5))
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
call S()
sign place 5 line=99 name=a buffer=1
call S()
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 3 name=a file=f.zzz
sign unplace 2 file=f.zzz
call S()
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
sign unplace group=* buffer=1
sign place 20 line=11 name=a buffer=1
sign undefine nosuch
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 4 line=3 name=b group=g2 buffer=1
echo Norm(sign_jump(1, '', 99))
sign define f bad=1
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
call S()
echo Norm(sign_unplace('g1', {'id': 4}))
echo Norm(sign_undefine('nosuch'))
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
echo Norm(sign_placelist(3))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define h text=Z linehl=Cursor
echo Norm(sign_place(0, '', 'a', 1, 'x'))
echo NormP(sign_getplaced('', {'lnum': 3}))
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
echo Norm(sign_unplace('', {'buffer': 99}))
call S()
echo NormP(sign_getplaced(1, {'id': 3}))
echo NormP(sign_getplaced(1, {'id': 3}))
call S()
sign place 13 line=2 name=a buffer=77
sign place 6 line=1 name=a priority=50 buffer=1
sign define a text=XY
sign define b text=é texthl=Foo
sign place 21 line=1 name=c buffer=2
call S()
sign place 9 line=2 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace 9 name=a
echo NormP(sign_getplaced(1, {'lnum': 0}))
call S()
sign define e text=\\
sign define c priority=20
call S()
sign unplace * group=* buffer=1
call S()
echo NormP(sign_getplaced(1, {'group': '*'}))
call S()
sign place 11 line=2 name=nosuch buffer=1
sign list
echo Norm(sign_undefine('fa'))
echo Norm(sign_jump(1, '', 99))
sign place 5 line=99 name=a buffer=1
call S()
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 3 name=b buffer=1
call S()
sign place 15 line=1 name=a group=* buffer=1
echo Norm(sign_unplace('*'))
call S()
echo NormP(sign_getplaced(1, 5))
sign list 007
sign define b text=é texthl=Foo
sign place 20 line=11 name=a buffer=1
echo NormP(sign_getplaced(99))
sign place line=2 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define b text=é texthl=Foo
sign place group=*
echo NormP(sign_getplaced(99))
echo NormP(sign_getplaced(1, {'lnum': 2}))
echo Norm(sign_getdefined('zz'))
sign define a text=\ X
sign jump 1 buffer=1
call S()
sign place 16 line=1 name=a group= buffer=1
echo NormP(sign_getplaced(99))
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
sign unplace 4 group=g1 buffer=1
echo Norm(sign_jump(1, '', 1))
sign define a text=
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 2 line=2 name=b buffer=1
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
call S()
echo Norm(sign_undefine('nosuch'))
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
echo NormP(sign_getplaced(1, 5))
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
call S()
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign place group=g1 buffer=1
sign define 007 text=7
call S()
sign place 6 line=1 name=a priority=50 buffer=1
call S()
sign place 4 line=3 name=b group=g2 buffer=1
echo NormP(sign_getplaced(1, {'lnum': 2}))
sign define b text=中
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
call S()
sign place 11 line=2 name=nosuch buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
sign unplace * group=* buffer=1
sign place line=1
call S()
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
sign define a text=XY
call S()
sign place 2 line=7 name=a buffer=1
call S()
sign unplace * buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define f bad=1
call S()
echo Norm(sign_unplace('x', 5))
echo NormP(sign_getplaced(1, {'lnum': 0}))
sign place 21 line=1 name=c buffer=2
sign place 4 line=3 name=a group=g1 file=f.zzz
sign place 10 name=a
call sign_define('fd', 'notdict')
sign place 10 name=a
sign place 12 line=0 name=a buffer=1
call S()
sign place group=* buffer=1
call S()
sign define a text=XY
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 017 line=3 name=a buffer=1
sign place file=f.zzz
sign place 3 line=5 name=c file=f.zzz
sign define d icon=x.png text=!
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define b text=é texthl=Foo
echo Norm(sign_unplace(5))
echo Norm(sign_unplace('grp'))
sign unplace 4 group=g1 buffer=1
sign place 14 line=2 name=a file=nosuch.zzz
call S()
sign define a text=ABC
call S()
normal! 5G
call S()
sign place 6 line=1 name=a priority=50 buffer=1
sign place 12 line=0 name=a buffer=1
call S()
sign place 2 line=2 name=b buffer=1
sign place group=*
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
sign jump 1
sign unplace 9 name=a
sign undefine a
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
sign place group= buffer=1
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
call S()
echo NormP(sign_getplaced(1, 5))
call S()
sign place group=g1
call S()
sign unplace * group=* buffer=1
sign jump 1 group=g1 file=g.zzz
sign place 5 line=99 name=a buffer=1
echo Norm(sign_place(0, '', 'a', 1, 'x'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
call S()
sign unplace 3 buffer=7
call S()
sign unplace 3 buffer=7
echo NormP(sign_getplaced(1, {'id': 'x'}))
call S()
sign unplace * group=g1 buffer=1
call sign_define(5)
call S()
sign place group=* buffer=1
sign place 2 line=7 name=a buffer=1
call S()
sign unplace * group=g1 buffer=1
call S()
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
call S()
sign place 4 line=3 name=a group=g1 file=f.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace group=* buffer=1
sign define c priority=0
sign define c priority=0
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define e text=\t
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
sign place 017 line=3 name=a buffer=1
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
sign place 2 line=2 name=b buffer=1
echo Norm(sign_place(0, '', 'a', 1, 'x'))
sign define a
call S()
sign list
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_unplace(''))
call S()
sign define c linehl=Bar numhl=Baz culhl=Qux
call S()
sign jump 8 group=g1 buffer=2
sign unplace group=* buffer=1
call S()
sign jump 3 buffer=1
normal! 5G
sign unplace *
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace('grp'))
2
echo Norm(sign_place(3, '', 'a', 1))
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
call S()
echo NormP(sign_getplaced('', {'lnum': 3}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 16 line=1 name=a group= buffer=1
call S()
echo Norm(sign_undefine('nosuch'))
sign define e text=\\
echo Norm(sign_jump(1, '', 1))
sign place 3 name=a file=f.zzz
sign place 2 line=2 name=b buffer=1
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
sign place 1 line=5 name=b buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
sign place 0 line=1 name=a buffer=1
sign define b text=é texthl=Foo
sign place 3 name=a file=f.zzz
echo Norm(sign_unplace('*'))
call S()
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
sign place 10 name=a
sign define a
sign jump 1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define c linehl=Bar numhl=Baz culhl=Qux
call S()
sign place 2 line=2 name=b buffer=1
call S()
sign define b text=中
call S()
sign undefine nosuch
call S()
sign place 2 line=2 name=b buffer=1
sign place 2 line=7 name=a buffer=1
call S()
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
call S()
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
sign place 2 line=7 name=a buffer=1
echo Norm(sign_placelist(3))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place line=2 name=a
call S()
sign place 3 name=b buffer=1
sign jump 1 buffer=1
echo Norm(sign_undefine('nosuch'))
sign place 4 line=3 name=b group=g2 buffer=1
sign unplace 3 group=g1 buffer=1
call S()
echo NormP(sign_getplaced(1, {'id': 'x'}))
sign place 4 line=3 name=b group=g2 buffer=1
echo Norm(sign_getdefined('zz'))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 5 line=99 name=a buffer=1
call S()
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
sign place 4 line=1 name=c group=g1 buffer=1
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
sign place group=* buffer=1
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
echo Norm(sign_getdefined('a'))
echo NormP(sign_getplaced(1, {'group': '*'}))
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
call S()
sign define
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define z text=
call S()
call sign_define('fd', 'notdict')
sign define d icon=x.png text=!
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
call S()
sign unplace *
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
call S()
call sign_define([])
sign place 7 line=1 name=b priority=3 buffer=1
echo Norm(sign_jump(1, 'grp', 1))
echo Norm(sign_jump(0, '', 1))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
sign define a
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
echo Norm(sign_unplace('', {'id': 0}))
sign jump 3 buffer=1
sign place line=1
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
sign place 4 line=3 name=a group=g1 file=f.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place group=g1
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
sign define a text=ABC
call S()
sign place 20 line=11 name=a buffer=1
echo Norm(sign_unplacelist(1))
call S()
call sign_define([])
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place buffer=1
sign define a text=ABC
sign undefine
call S()
sign define
echo Norm(sign_jump(1, '', 99))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 7 line=1 name=b priority=3 buffer=1
call S()
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
sign place 13 line=2 name=a buffer=77
call sign_define(5)
echo Norm(sign_unplace(5))
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
echo Norm(sign_place(3, '', 'a', 1))
call S()
echo Norm(sign_jump(1, 'grp', 1))
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
sign place 2 line=7 name=a buffer=1
call S()
sign unplace * group=* buffer=1
call S()
echo NormP(sign_getplaced(1, {'group': '*'}))
call S()
echo Norm(sign_unplace('', {'buffer': 99}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
call sign_define('fd', 'notdict')
call S()
sign place 20 line=11 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 13 line=2 name=a buffer=77
sign define
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(99))
sign place 21 line=1 name=c buffer=2
sign place 9 line=2 name=a
sign define a text=XY
sign place 4 line=1 name=c group=g1 buffer=1
sign place group=zz
echo Norm(sign_unplace(5))
sign define f bad=1
sign define a text=
echo NormP(sign_getplaced(1, {'lnum': 2}))
sign define a text=X
echo Norm(sign_getdefined('a'))
call sign_define('fd', 'notdict')
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign list a
call S()
sign list 007
sign define a text=X
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
echo Norm(sign_jump(1, '', 1))
echo Norm(sign_jump(1, '', 99))
sign place name=a
echo Norm(sign_unplace(''))
sign place 2 line=2 name=b buffer=1
sign place buffer=1
call S()
echo Norm(sign_unplace('x', 5))
sign place 12 line=0 name=a buffer=1
call S()
sign place name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace 3 group=g1 buffer=1
sign define a text=X\ 
sign unplace * buffer=1
echo NormP(sign_getplaced(1, {'id': 'x'}))
call S()
echo Norm(sign_placelist(3))
sign jump 1 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 7 line=1 name=b priority=3 buffer=1
sign place group=*
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define d icon=x.png text=!
call S()
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
echo NormP(sign_getplaced(1, {'lnum': 2}))
echo Norm(sign_unplace('', {'buffer': 99}))
call S()
sign place name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define('fd', 'notdict')
call S()
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
call S()
sign place 4 line=1 name=c group=g1 buffer=1
echo Norm(sign_unplace('', {'id': 0}))
sign place 12 line=0 name=a buffer=1
sign place line=2 name=a
call S()
sign define g texthl=
sign unplace 1 buffer=1
sign unplace * group=
call S()
sign define c text=>> priority=5
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define a text=
call S()
sign define b text=é texthl=Foo
sign unplace *
call sign_define([])
echo Norm(sign_unplace('*'))
sign define c priority=20
sign place 017 line=3 name=a buffer=1
sign undefine b
sign place 3 line=5 name=c file=f.zzz
sign place 6 line=1 name=a priority=50 buffer=1
sign unplace * buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
2
call S()
sign unplace group=* buffer=1
call S()
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
sign place 21 line=1 name=c buffer=2
call S()
sign place 20 line=11 name=a buffer=1
call S()
sign place 15 line=1 name=a group=* buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
echo NormP(sign_getplaced(1, {'group': '*'}))
sign unplace 1
sign define g texthl=
sign define a text=XY
call S()
sign place 16 line=1 name=a group= buffer=1
sign place 1 line=5 name=b buffer=1
call S()
echo Norm(sign_unplacelist(1))
sign place 2 line=2 name=b buffer=1
sign define a text=XY
call S()
sign define h text=Z linehl=Cursor
echo Norm(sign_placelist(3))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 2 line=7 name=a buffer=1
call S()
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
sign define 007 text=7
sign place line=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 16 line=1 name=a group= buffer=1
call S()
sign place group=g1 buffer=1
echo Norm(sign_unplace('*', {'buffer': 1}))
sign jump 1 group=g1 file=g.zzz
sign place 1 line=2 name=a file=f.zzz
sign define c priority=0
sign define d icon=x.png text=!
sign unplace 99
call S()
sign place 11 line=2 name=nosuch buffer=1
echo NormP(sign_getplaced(99))
call S()
sign place 14 line=2 name=a file=nosuch.zzz
sign place 10 name=a
sign place 3 name=a file=f.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
call S()
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
echo Norm(sign_jump(0, '', 1))
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
sign define a text=XY
echo Norm(sign_undefine(5))
sign unplace * group=g1 buffer=1
sign place 20 line=11 name=a buffer=1
sign unplace group=* buffer=1
call S()
echo Norm(sign_jump(0, '', 1))
call S()
echo Norm(sign_unplace(''))
sign place 21 line=1 name=c buffer=2
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
sign define e text=\t
sign place 20 line=11 name=a buffer=1
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
sign define a text=
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
sign undefine c
call S()
sign place 2 line=2 name=b buffer=1
sign place 3 name=a file=f.zzz
sign place buffer=1
echo NormP(sign_getplaced(1, {'id': 3}))
call sign_define('', {})
call S()
sign unplace 1 buffer=1
call S()
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 2 group=g2 buffer=1
call S()
echo NormP(sign_getplaced(1, {'id': 3}))
call sign_define('fd', 'notdict')
sign define e text=\\
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
echo Norm(sign_place(0, '', 'a', 1, 'x'))
sign define 0 text=0
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
call S()
echo Norm(sign_placelist(3))
call S()
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
echo Norm(sign_unplace('*'))
sign place 20 line=11 name=a buffer=1
sign place 5 line=99 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace 2 file=f.zzz
echo Norm(sign_unplace('grp'))
sign place 1 line=5 name=b buffer=1
echo Norm(sign_undefine())
sign place 15 line=1 name=a group=* buffer=1
sign define g texthl=
sign place line=1
call S()
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
call sign_define([])
call S()
sign place 14 line=2 name=a file=nosuch.zzz
call S()
sign place 1 line=2 name=a file=f.zzz
echo Norm(sign_unplace('*'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 2 group=g2 buffer=1
call S()
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
call S()
sign place 2 line=2 name=b buffer=1
sign list
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define d icon=x.png text=!
sign list 007
call S()
sign list nosuch
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign list 007
echo Norm(sign_placelist(3))
call S()
sign place 13 line=2 name=a buffer=77
echo Norm(sign_unplace('x', 5))
sign place group=g1
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
call S()
echo Norm(sign_unplace('g1', {'id': 4}))
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 3 name=a file=f.zzz
sign undefine b
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
call S()
echo NormP(sign_getplaced(99))
sign define a text=X
sign place 11 line=2 name=nosuch buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define 007 text=7
call S()
sign define b text=中
echo NormP(sign_getplaced(1, {'id': 3}))
sign place group=* buffer=1
sign place 5 line=99 name=a buffer=1
call S()
echo Norm(sign_unplacelist(1))
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
sign undefine c
sign define f bad=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define c priority=20
call S()
sign place 11 line=2 name=nosuch buffer=1
sign jump 1 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
call S()
sign define a text=ABC
echo Norm(sign_getdefined('a'))
call S()
sign define c text=>> priority=5
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define a text=
call S()
sign define c linehl=Bar numhl=Baz culhl=Qux
sign define c priority=20
call S()
echo NormP(sign_getplaced(1, {'id': 'x'}))
call S()
echo Norm(sign_jump(0, '', 1))
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
sign place 20 line=11 name=a buffer=1
sign place 6 line=1 name=a priority=50 buffer=1
sign unplace * buffer=2
sign jump
call S()
echo NormP(sign_getplaced(1, 5))
sign list nosuch
sign define c priority=0
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 12 line=0 name=a buffer=1
call S()
sign define c text=>> priority=5
sign place 1 line=5 name=b buffer=1
sign jump 1 group=g1 file=g.zzz
sign define c linehl=Bar numhl=Baz culhl=Qux
sign place 11 line=2 name=nosuch buffer=1
call S()
echo Norm(sign_undefine('nosuch'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign undefine c
sign unplace 1 buffer=1
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
sign place 15 line=1 name=a group=* buffer=1
call sign_define(5)
sign place 4 line=3 name=a group=g1 file=f.zzz
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
call S()
sign place 3 line=5 name=c file=f.zzz
sign place group=g1
call S()
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
sign place 5 line=99 name=a buffer=1
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
echo Norm(sign_undefine(5))
call S()
sign unplace 3 group=g1 buffer=1
call S()
sign define c priority=0
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
echo Norm(sign_unplacelist(1))
sign place 4 line=1 name=c group=g1 buffer=1
call S()
sign place 1 line=2 name=a file=f.zzz
echo NormP(sign_getplaced(1, {'lnum': 2}))
sign place 3 name=a file=f.zzz
sign place line=2 name=a
sign jump 1 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 3 name=b buffer=1
sign unplace * buffer=1
sign place 9 line=2 name=a
call S()
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
call S()
echo Norm(sign_place(0, '', 'a', 1, 'x'))
echo Norm(sign_undefine())
call S()
sign define c priority=20
call S()
sign place 14 line=2 name=a file=nosuch.zzz
call S()
sign undefine b
call S()
sign unplace group=g1
sign define
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define c priority=0
sign place line=2 name=a
call sign_define([])
sign define a text=X
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
sign unplace group=g1
call S()
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
echo Norm(sign_place(0, '', 'a', 1, 'x'))
sign define d icon=x.png text=!
call S()
sign place group= buffer=1
call S()
sign define c linehl=Bar numhl=Baz culhl=Qux
sign place 21 line=1 name=c buffer=2
sign define a
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place group=zz
sign define b text=中
echo Norm(sign_place(3, '', 'a', 1))
sign place 1 line=2 name=a file=f.zzz
sign define 0 text=0
sign jump 1 name=a buffer=1
echo NormP(sign_getplaced(1, {'group': '*'}))
echo NormP(sign_getplaced('', {'lnum': 3}))
echo Norm(sign_unplace('', {'id': 0}))
sign define c priority=20
sign place 9 line=2 name=a
echo NormP(sign_getplaced(1, {'id': 3}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
2
sign place 21 line=1 name=c buffer=2
call sign_define('fd', 'notdict')
sign place 16 line=1 name=a group= buffer=1
echo Norm(sign_unplace('*', {'buffer': 1}))
call S()
echo NormP(sign_getplaced(1, {'id': 'x'}))
call S()
sign place 14 line=2 name=a file=nosuch.zzz
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
echo Norm(sign_jump(0, '', 1))
call S()
echo Norm(sign_jump(1, 'grp', 1))
echo Norm(sign_jump(1, '', 99))
call S()
sign define e text=\t
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 4 line=1 name=c group=g1 buffer=1
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
call S()
sign define f bad=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define f bad=1
call S()
sign define c priority=0
echo NormP(sign_getplaced(1, 5))
call S()
echo Norm(sign_undefine(5))
echo NormP(sign_getplaced(1, {'group': '*'}))
call S()
sign unplace *
echo Norm(sign_place(0, '', 'a', 1, 'x'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 15 line=1 name=a group=* buffer=1
call S()
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
call S()
sign place 7 line=1 name=b priority=3 buffer=1
call S()
sign place 16 line=1 name=a group= buffer=1
sign place 3 line=5 name=c file=f.zzz
sign place 4 line=1 name=c group=g1 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 12 line=0 name=a buffer=1
sign place 4 line=3 name=b group=g2 buffer=1
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
sign unplace 2 file=f.zzz
call S()
sign jump
echo NormP(sign_getplaced(1, {'id': 3}))
sign unplace 3 group=g1 buffer=1
sign place 3 name=a file=f.zzz
call S()
sign place 9 line=2 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place group=*
sign place 13 line=2 name=a buffer=77
call S()
sign place name=a
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
sign define c priority=20
call S()
echo NormP(sign_getplaced(1, {'id': 'x'}))
sign place group=g1
call S()
sign undefine a
sign place 3 name=b buffer=1
sign place line=2 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace * group=g1 buffer=1
sign define c linehl=Bar numhl=Baz culhl=Qux
sign define z text=
sign place 4 line=3 name=a group=g1 file=f.zzz
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
call sign_define([])
call S()
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
sign jump 2 group=g2 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 16 line=1 name=a group= buffer=1
sign define g texthl=
call S()
echo Norm(sign_place(3, '', 'a', 1))
call S()
call sign_define('fd', 'notdict')
echo Norm(sign_undefine(5))
call S()
sign jump 2 group=g2 buffer=1
echo Norm(sign_unplace('*'))
sign place buffer=9
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
call S()
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
sign place group= buffer=1
call S()
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
sign define z text=
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 14 line=2 name=a file=nosuch.zzz
call S()
sign unplace 99
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_getdefined('a'))
sign place 4 line=1 name=c group=g1 buffer=1
call S()
echo Norm(sign_undefine('nosuch'))
sign place 3 name=b buffer=1
sign define a
sign place 10 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 20 line=11 name=a buffer=1
sign unplace * buffer=1
sign define c priority=0
call S()
sign define g texthl=
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
sign place 20 line=11 name=a buffer=1
call S()
sign list a
call S()
sign define a text=\ X
sign unplace * group=
sign define c priority=20
sign define a text=XY
echo Norm(sign_place(3, '', 'a', 1))
call S()
sign define c linehl=Bar numhl=Baz culhl=Qux
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo NormP(sign_getplaced('', {'lnum': 3}))
call S()
sign place 3 line=5 name=c file=f.zzz
echo Norm(sign_unplace('g1', {'id': 4}))
call S()
echo Norm(sign_jump(1, '', 99))
sign unplace 1 line=2
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
call S()
sign place 14 line=2 name=a file=nosuch.zzz
call S()
sign undefine
call S()
sign place 13 line=2 name=a buffer=77
call S()
sign place 2 line=2 name=b buffer=1
call S()
echo Norm(sign_place(3, '', 'a', 1))
sign define z text=
sign define
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_getdefined('zz'))
sign place 1 line=2 name=a file=f.zzz
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
sign place 3 line=5 name=c file=f.zzz
call S()
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
sign place 10 name=a
echo Norm(sign_place(3, '', 'a', 1))
sign define a text=
sign jump 8 group=g1 buffer=2
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
sign define b text=é texthl=Foo
sign place 4 line=1 name=c group=g1 buffer=1
echo Norm(sign_unplace(5))
call S()
sign place 4 line=3 name=a group=g1 file=f.zzz
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
echo Norm(sign_unplace('grp'))
sign place 12 line=0 name=a buffer=1
echo Norm(sign_unplace('', {'id': 0}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
sign unplace * buffer=1
sign define a text=ABC
sign place 9 line=2 name=a
call S()
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign define g texthl=
call S()
echo Norm(sign_unplace(''))
call S()
echo NormP(sign_getplaced(1, {'group': '*'}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 1 line=5 name=b buffer=1
sign unplace group=* buffer=1
call S()
sign place 14 line=2 name=a file=nosuch.zzz
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
sign define e text=\\
call S()
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
call S()
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign place 13 line=2 name=a buffer=77
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
sign define b text=中
echo Norm(sign_unplacelist(1))
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
echo NormP(sign_getplaced(1, {'id': 'x'}))
echo Norm(sign_unplace('x', 5))
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
call S()
sign place 10 name=a
sign place 4 line=3 name=b group=g2 buffer=1
echo NormP(sign_getplaced(1, {'id': 'x'}))
call S()
sign place 14 line=2 name=a file=nosuch.zzz
sign place 20 line=11 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo NormP(sign_getplaced(1, {'lnum': 0}))
echo NormP(sign_getplaced(1, {'group': '*'}))
sign place group=*
call S()
sign define a text=X
sign place 13 line=2 name=a buffer=77
sign jump 1 group=g1 file=g.zzz
sign place 21 line=1 name=c buffer=2
sign define a text=ABC
call S()
echo Norm(sign_jump(0, '', 1))
echo Norm(sign_unplace('*', {'buffer': 1}))
sign define e text=\\
call S()
sign define e text=\t
echo Norm(sign_undefine())
sign place 11 line=2 name=nosuch buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 11 line=2 name=nosuch buffer=1
sign define a text=X\ 
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_jump(1, '', 99))
sign unplace * group=
call S()
sign place line=1
call S()
sign place 6 line=1 name=a priority=50 buffer=1
sign define d icon=x.png text=!
sign jump 1 file=f.zzz
sign place 2 line=2 name=b buffer=1
sign define a text=
sign define c priority=0
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place name=a
call sign_define('fd', 'notdict')
sign unplace 4 group=* buffer=1
call S()
sign unplace 1
sign place 1 line=5 name=b buffer=1
sign define b text=é texthl=Foo
sign define d icon=x.png text=!
sign jump 3 buffer=1
echo Norm(sign_undefine(5))
call sign_define(5)
call S()
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
sign place line=2 name=a
echo Norm(sign_unplace('g1', {'id': 4}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 1 line=2 name=a file=f.zzz
sign define 007 text=7
sign undefine
call S()
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
sign define a text=XY
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
sign define h text=Z linehl=Cursor
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign define c linehl=Bar numhl=Baz culhl=Qux
echo NormP(sign_getplaced(1, 5))
call S()
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
sign place 20 line=11 name=a buffer=1
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
sign undefine b
sign place 3 name=a file=f.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define a text=XY
call S()
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, {'lnum': 0}))
call S()
sign define a text=X
sign jump 2 group=g2 buffer=1
sign place 4 line=3 name=a group=g1 file=f.zzz
sign jump 1 group=g1
call S()
sign place buffer=9
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 12 line=0 name=a buffer=1
sign define e text=\t
sign define c text=>> priority=5
sign define 007 text=7
call S()
sign define 007 text=7
call S()
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
call S()
sign unplace 3 group=g1 buffer=1
call S()
sign place 1 line=2 name=a file=f.zzz
sign place
sign place 2 line=2 name=b buffer=1
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
call S()
sign place 9 line=2 name=a
sign place 3 name=a file=f.zzz
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 0 line=1 name=a buffer=1
sign place 12 line=0 name=a buffer=1
sign define e text=\t
call S()
sign list 007
call S()
call sign_define('', {})
sign place 15 line=1 name=a group=* buffer=1
call S()
echo Norm(sign_unplace('*'))
call S()
sign place 4 line=3 name=b group=g2 buffer=1
call S()
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign define d icon=x.png text=!
echo Norm(sign_unplace(''))
echo Norm(sign_unplace('', {'buffer': 99}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace * buffer=1
echo Norm(sign_unplace('', {'id': 0}))
sign define
call S()
call sign_define('', {})
sign list a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
call S()
echo Norm(sign_unplace(5))
call sign_define([])
call S()
sign define z text=
call S()
sign jump 1 buffer=1
call S()
echo NormP(sign_getplaced(1, {'id': 'x'}))
call S()
sign place 4 line=3 name=a group=g1 file=f.zzz
sign place 21 line=1 name=c buffer=2
call S()
sign define e text=\t
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define a text=XY
echo NormP(sign_getplaced('', {'lnum': 3}))
sign define g texthl=
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
echo Norm(sign_unplace('grp'))
sign place 4 line=3 name=b group=g2 buffer=1
echo Norm(sign_jump(1, '', 99))
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_undefine(5))
call S()
sign unplace 4 group=g1 buffer=1
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
normal! 5G
call S()
sign place buffer=9
call S()
sign unplace 3 group=g1 buffer=1
sign define c linehl=Bar numhl=Baz culhl=Qux
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_unplace('*'))
call S()
echo NormP(sign_getplaced(1, {'id': 3}))
echo NormP(sign_getplaced(1, 5))
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
sign define b text=中
sign place 3 name=a file=f.zzz
call S()
call sign_define(5)
sign place 6 line=1 name=a priority=50 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 2 group=g2 buffer=1
sign place 5 line=99 name=a buffer=1
sign define 007 text=7
call S()
sign define g texthl=
echo Norm(sign_getdefined('a'))
sign place 4 line=3 name=a group=g1 file=f.zzz
call S()
sign unplace 5 buffer=1 x
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
echo Norm(sign_unplace(''))
sign jump 1
sign jump 1
sign place 2 line=7 name=a buffer=1
echo Norm(sign_unplacelist(1))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace
call S()
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
sign place file=f.zzz
sign unplace 2 file=f.zzz
call S()
sign place 13 line=2 name=a buffer=77
echo Norm(sign_undefine(5))
echo Norm(sign_unplace('g1', {'id': 4}))
call S()
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
call S()
sign place 16 line=1 name=a group= buffer=1
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define('', {})
sign define e text=\t
sign place 4 line=1 name=c group=g1 buffer=1
call S()
sign define
sign unplace group=g1
sign unplace 3 group=g1 buffer=1
call S()
sign place 13 line=2 name=a buffer=77
sign place 4 line=3 name=b group=g2 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define e text=\\
echo NormP(sign_getplaced(99))
call S()
sign place group=* buffer=1
echo Norm(sign_undefine())
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place group= buffer=1
call S()
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
sign place 1 line=2 name=a file=f.zzz
call S()
echo NormP(sign_getplaced(1, {'group': '*'}))
sign define e text=\\
sign define c priority=20
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
echo Norm(sign_unplacelist(1))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 6 line=1 name=a priority=50 buffer=1
echo Norm(sign_jump(1, 'grp', 1))
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define('fd', 'notdict')
echo Norm(sign_jump(1, '', 99))
sign place 3 name=a file=f.zzz
echo Norm(sign_undefine(5))
call S()
sign place group=g1
sign place 3 name=a file=f.zzz
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
call S()
sign place group=zz
sign define a text=XY
call S()
sign undefine nosuch
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
call S()
sign place 1 line=2 name=a file=f.zzz
call sign_define(5)
call S()
echo Norm(sign_undefine('nosuch'))
call S()
sign place group= buffer=1
sign unplace 4 group=g1 buffer=1
sign place 2 line=7 name=a buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace('', {'buffer': 99}))
call S()
sign define e text=\\
sign place 10 name=a
sign place 10 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define b text=é texthl=Foo
call S()
sign define g texthl=
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
echo Norm(sign_unplace('', {'id': 0}))
sign define c linehl=Bar numhl=Baz culhl=Qux
call S()
sign undefine b
sign place 11 line=2 name=nosuch buffer=1
echo Norm(sign_jump(1, '', 99))
sign place 017 line=3 name=a buffer=1
call S()
sign jump 1 group=g1
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
sign place 20 line=11 name=a buffer=1
call S()
echo Norm(sign_unplacelist(1))
sign place 9 line=2 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 99 buffer=1
call S()
sign place 11 line=2 name=nosuch buffer=1
echo Norm(sign_undefine('nosuch'))
sign define g texthl=
call S()
sign define a text=ABC
sign place 1 line=2 name=a file=f.zzz
echo NormP(sign_getplaced(99))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 14 line=2 name=a file=nosuch.zzz
call S()
sign define b text=中
sign define 0 text=0
sign define 0 text=0
sign define 007 text=7
sign define c text=>> priority=5
call S()
echo Norm(sign_undefine(5))
echo Norm(sign_unplace('g1', {'id': 4}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
call S()
sign place 1 line=5 name=b buffer=1
call S()
echo Norm(sign_getdefined('a'))
sign list
call S()
echo Norm(sign_unplace('grp'))
call S()
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
call S()
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
call S()
call sign_define([])
sign place file=f.zzz
sign place group= buffer=1
call S()
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define a text=XY
sign place 3 line=5 name=c file=f.zzz
echo Norm(sign_jump(1, '', 99))
call S()
sign place 11 line=2 name=nosuch buffer=1
call S()
sign define c text=>> priority=5
sign unplace 4 group=g1 buffer=1
sign place group=* buffer=1
sign define h text=Z linehl=Cursor
sign place 017 line=3 name=a buffer=1
call S()
sign place 017 line=3 name=a buffer=1
sign undefine c
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 11 line=2 name=nosuch buffer=1
sign define b text=中
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
echo NormP(sign_getplaced(1, 5))
echo Norm(sign_jump(0, '', 1))
sign define a text=
echo Norm(sign_jump(1, 'grp', 1))
call S()
sign place 3 name=b buffer=1
echo Norm(sign_undefine())
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign jump 99 buffer=1
sign define 007 text=7
sign place line=2 name=a
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
call S()
sign define a text=X\ 
sign unplace * buffer=1
sign place 13 line=2 name=a buffer=77
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
sign place group=* buffer=1
sign place line=1
call S()
echo Norm(sign_jump(1, '', 99))
echo Norm(sign_getdefined('zz'))
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
sign define e text=\t
sign define e text=\t
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define d icon=x.png text=!
call S()
sign place 21 line=1 name=c buffer=2
sign list
call S()
sign define z text=
call S()
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
call S()
sign unplace * buffer=1
call S()
sign undefine a
echo Norm(sign_unplace(5))
call S()
sign define b text=中
sign place 4 line=1 name=c group=g1 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define c text=>> priority=5
call sign_define('fd', 'notdict')
call S()
echo Norm(sign_getdefined('zz'))
call S()
sign place group=g1 buffer=1
2
sign place 4 line=1 name=c group=g1 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
call S()
echo NormP(sign_getplaced(1, {'lnum': 0}))
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
call S()
sign unplace 4 group=* buffer=1
call S()
sign unplace 5 buffer=1 x
call S()
sign define 0 text=0
echo NormP(sign_getplaced(1, {'group': '*'}))
call S()
echo Norm(sign_getdefined('a'))
call S()
sign jump 1
sign define a text=ABC
call S()
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
sign place group=g1
sign place 1 line=5 name=b buffer=1
sign place 6 line=1 name=a priority=50 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define a text=ABC
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
echo Norm(sign_place(0, '', 'a', 1, 'x'))
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
echo Norm(sign_placelist(3))
sign unplace 2 file=f.zzz
echo Norm(sign_unplace(5))
sign place 15 line=1 name=a group=* buffer=1
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
call S()
sign place 21 line=1 name=c buffer=2
call S()
sign place 0 line=1 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 1 name=a buffer=1
sign define a text=ABC
sign place 6 line=1 name=a priority=50 buffer=1
sign define a text=\ X
call S()
sign define a text=\ X
sign define c priority=0
sign place 4 line=1 name=c group=g1 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
sign list 007
sign place 21 line=1 name=c buffer=2
call S()
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place buffer=1
sign define g texthl=
echo Norm(sign_jump(0, '', 1))
call S()
sign define a
sign place 9 line=2 name=a
sign place line=2 name=a
sign place 3 name=a file=f.zzz
echo Norm(sign_unplace('', {'buffer': 99}))
call S()
echo Norm(sign_unplace('*', {'buffer': 1}))
sign unplace
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace 1 line=2
call S()
sign place 1 line=2 name=a file=f.zzz
echo NormP(sign_getplaced(1, {'lnum': 2}))
call S()
sign define h text=Z linehl=Cursor
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign place 15 line=1 name=a group=* buffer=1
call S()
echo Norm(sign_undefine('nosuch'))
echo Norm(sign_jump(1, '', 99))
sign place name=a
call S()
sign place 2 line=2 name=b buffer=1
sign place 2 line=7 name=a buffer=1
call S()
sign place 2 line=7 name=a buffer=1
call S()
sign place group=*
sign unplace 3 buffer=7
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define c priority=0
sign jump 1 buffer=1
sign place 13 line=2 name=a buffer=77
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
sign place 11 line=2 name=nosuch buffer=1
sign define z text=
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_getdefined('zz'))
sign unplace 1
call S()
sign jump 2 group=g2 buffer=1
sign define a text=
call S()
echo NormP(sign_getplaced(1, {'id': 3}))
sign define a text=X\ 
call S()
2
sign place 13 line=2 name=a buffer=77
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, {'lnum': 0}))
call S()
sign place 4 line=3 name=b group=g2 buffer=1
sign define a text=
echo Norm(sign_unplace('', {'id': 0}))
call S()
sign place 9 line=2 name=a
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign define a text=XY
call S()
echo Norm(sign_jump(0, '', 1))
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 017 line=3 name=a buffer=1
sign define g texthl=
call S()
2
sign undefine b
call sign_define('fd', 'notdict')
sign place 15 line=1 name=a group=* buffer=1
echo Norm(sign_unplace('x', 5))
call S()
sign unplace group=* buffer=1
sign place 0 line=1 name=a buffer=1
echo Norm(sign_undefine('nosuch'))
sign define b text=é texthl=Foo
call S()
echo NormP(sign_getplaced(1, 5))
call S()
sign define c linehl=Bar numhl=Baz culhl=Qux
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define d icon=x.png text=!
echo Norm(sign_jump(1, '', 99))
sign unplace group=g1
call S()
sign place 14 line=2 name=a file=nosuch.zzz
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign place 3 name=a file=f.zzz
sign unplace 4 group=* buffer=1
sign undefine
sign place 3 line=5 name=c file=f.zzz
call S()
sign define c priority=20
sign unplace * group=g1 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign unplace * group=
sign unplace 99
sign define f bad=1
call S()
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
call S()
sign place 4 line=3 name=b group=g2 buffer=1
echo Norm(sign_place(3, '', 'a', 1))
sign place 4 line=1 name=c group=g1 buffer=1
call S()
sign place 10 name=a
echo Norm(sign_jump(1, '', 99))
sign place 16 line=1 name=a group= buffer=1
sign define c text=>> priority=5
call sign_define([])
sign place 3 name=b buffer=1
sign place 017 line=3 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, {'lnum': 2}))
sign place 1 line=2 name=a file=f.zzz
sign define e text=\\
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
sign unplace 4 group=g1 buffer=1
call S()
sign place group= buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 16 line=1 name=a group= buffer=1
call S()
sign define a text=X\ 
call S()
sign place 6 line=1 name=a priority=50 buffer=1
call S()
echo Norm(sign_jump(1, 'grp', 1))
sign define a text=ABC
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define a text=X\ 
echo Norm(sign_unplacelist(1))
sign place 16 line=1 name=a group= buffer=1
call S()
sign undefine b
sign define e text=\\
sign jump 1 group=g1
sign jump 2 group=g2 buffer=1
sign place buffer=1
sign place 11 line=2 name=nosuch buffer=1
call S()
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
echo Norm(sign_unplace('*'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define f bad=1
sign place 3 name=a file=f.zzz
echo Norm(sign_undefine(5))
sign define c priority=20
call S()
sign place 3 name=a file=f.zzz
sign place 017 line=3 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
echo Norm(sign_unplacelist(1))
sign place 13 line=2 name=a buffer=77
call S()
sign place name=a
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
call S()
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
sign unplace 1 line=2
sign place 9 line=2 name=a
sign place 3 line=5 name=c file=f.zzz
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace 99
call S()
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
sign define b text=中
echo Norm(sign_place(3, '', 'a', 1))
sign define a
echo Norm(sign_unplace('g1', {'id': 4}))
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
call S()
call sign_define(5)
call S()
echo NormP(sign_getplaced(1, {'id': 3}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place group=* buffer=1
sign unplace 5 buffer=1 x
sign place 12 line=0 name=a buffer=1
echo Norm(sign_unplace('g1', {'id': 4}))
echo Norm(sign_getdefined('a'))
sign unplace 99
call S()
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
sign place 3 name=a file=f.zzz
call S()
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
sign place 3 name=a file=f.zzz
sign place 4 line=3 name=a group=g1 file=f.zzz
call sign_define('', {})
call S()
echo Norm(sign_unplace('', {'buffer': 99}))
echo Norm(sign_unplace('x', 5))
sign place group=* buffer=1
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
echo Norm(sign_unplace('', {'buffer': 99}))
sign define 0 text=0
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 0 line=1 name=a buffer=1
echo Norm(sign_unplace('x', 5))
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
sign define b text=é texthl=Foo
sign place 6 line=1 name=a priority=50 buffer=1
sign define b text=中
call S()
sign place 10 name=a
echo NormP(sign_getplaced(99))
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
sign define h text=Z linehl=Cursor
sign place 12 line=0 name=a buffer=1
sign unplace
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define(5)
sign jump
echo Norm(sign_unplace(''))
sign place 20 line=11 name=a buffer=1
echo Norm(sign_unplace('x', 5))
call S()
sign place 12 line=0 name=a buffer=1
call S()
sign place 1 line=5 name=b buffer=1
sign place 10 name=a
echo NormP(sign_getplaced(99))
sign define d icon=x.png text=!
call S()
sign define 0 text=0
call sign_define('fd', 'notdict')
call S()
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 6 line=1 name=a priority=50 buffer=1
sign define a
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
sign jump 3 buffer=1
sign place 0 line=1 name=a buffer=1
call S()
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
echo Norm(sign_unplacelist(1))
sign place 20 line=11 name=a buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define c linehl=Bar numhl=Baz culhl=Qux
echo NormP(sign_getplaced(1, {'id': 3}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace(''))
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
call S()
echo Norm(sign_undefine())
sign place 3 name=b buffer=1
sign place 4 line=3 name=a group=g1 file=f.zzz
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
sign define a text=\ X
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
sign place 7 line=1 name=b priority=3 buffer=1
call S()
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
sign define h text=Z linehl=Cursor
sign place group=zz
sign place 21 line=1 name=c buffer=2
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
echo NormP(sign_getplaced(1, {'lnum': 0}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
sign jump 8 group=g1 buffer=2
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
call S()
sign jump
sign define c priority=20
sign list a
call S()
sign unplace * group=
call sign_define(5)
sign place group= buffer=1
call S()
sign define a
call S()
echo NormP(sign_getplaced(1, {'id': 3}))
echo NormP(sign_getplaced('', {'lnum': 3}))
call S()
sign place 4 line=3 name=b group=g2 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 4 line=1 name=c group=g1 buffer=1
sign place 11 line=2 name=nosuch buffer=1
call S()
sign place 16 line=1 name=a group= buffer=1
echo Norm(sign_place(3, '', 'a', 1))
call S()
echo Norm(sign_unplace('*', {'buffer': 1}))
echo Norm(sign_jump(1, '', 1))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 6 line=1 name=a priority=50 buffer=1
sign place 4 line=1 name=c group=g1 buffer=1
echo Norm(sign_unplace('grp'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_unplace('*', {'buffer': 1}))
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
call S()
sign jump 1 group=g1 file=g.zzz
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
echo Norm(sign_unplace('', {'id': 0}))
echo NormP(sign_getplaced(1, 5))
sign undefine c
sign place 11 line=2 name=nosuch buffer=1
echo NormP(sign_getplaced('', {'lnum': 3}))
call S()
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced('', {'lnum': 3}))
call S()
sign define a text=XY
echo Norm(sign_getdefined('zz'))
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
echo NormP(sign_getplaced(1, {'group': '*'}))
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
echo NormP(sign_getplaced(99))
call sign_define(5)
sign define g texthl=
echo Norm(sign_place(3, '', 'a', 1))
call S()
sign unplace 2 file=f.zzz
sign jump 99 buffer=1
sign place 4 line=3 name=a group=g1 file=f.zzz
sign place 6 line=1 name=a priority=50 buffer=1
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
sign place 4 line=3 name=b group=g2 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 7 line=1 name=b priority=3 buffer=1
sign place 5 line=99 name=a buffer=1
call S()
echo Norm(sign_unplacelist(1))
echo Norm(sign_undefine(5))
sign define a text=XY
sign define a text=
sign place line=2 name=a
call S()
echo Norm(sign_getdefined('a'))
call S()
echo NormP(sign_getplaced(1, {'id': 'x'}))
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign unplace * group=
call S()
sign jump 1 file=f.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define a text=X\ 
sign place 14 line=2 name=a file=nosuch.zzz
call S()
sign place 4 line=3 name=b group=g2 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_undefine('nosuch'))
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced('', {'lnum': 3}))
sign define e text=\t
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
sign place 1 line=5 name=b buffer=1
call S()
sign jump
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define c linehl=Bar numhl=Baz culhl=Qux
call S()
sign define a text=ABC
sign list 007
call S()
2
sign place 9 line=2 name=a
call S()
sign place 4 line=1 name=c group=g1 buffer=1
sign define e text=\\
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, {'lnum': 2}))
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
call S()
sign place 017 line=3 name=a buffer=1
call S()
echo Norm(sign_unplace(''))
call S()
sign unplace 1 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, {'group': '*'}))
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
2
sign unplace 1 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace group=g1
call S()
sign undefine b
call S()
sign unplace 1
sign define f bad=1
echo NormP(sign_getplaced(1, {'id': 3}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place line=1
sign unplace * group=g1 buffer=1
call S()
sign undefine b
sign define a text=ABC
sign place 12 line=0 name=a buffer=1
call S()
sign define a text=XY
call S()
sign define c priority=20
call S()
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
call S()
echo NormP(sign_getplaced(1, {'id': 'x'}))
sign define c linehl=Bar numhl=Baz culhl=Qux
echo NormP(sign_getplaced(1, {'id': 'x'}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define d icon=x.png text=!
echo Norm(sign_jump(1, '', 1))
call sign_define('', {})
call S()
sign define 0 text=0
sign define c text=>> priority=5
sign define c linehl=Bar numhl=Baz culhl=Qux
echo Norm(sign_undefine('fa'))
normal! 5G
sign define z text=
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_jump(1, '', 99))
call S()
sign define b text=中
sign place 4 line=3 name=a group=g1 file=f.zzz
sign place buffer=1
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
call S()
sign jump 1 buffer=1
sign unplace * group=
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 15 line=1 name=a group=* buffer=1
sign place 5 line=99 name=a buffer=1
echo Norm(sign_undefine('nosuch'))
sign unplace 1 line=2
sign define d icon=x.png text=!
sign define c priority=0
sign define e text=\t
echo Norm(sign_unplace('', {'id': 0}))
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
2
call S()
sign list 007
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 2 group=g2 buffer=1
sign define a text=XY
call S()
sign place 4 line=1 name=c group=g1 buffer=1
sign define f bad=1
sign define a text=
sign define a text=X
call S()
sign place 3 name=b buffer=1
echo Norm(sign_undefine())
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
call S()
call sign_define('', {})
echo Norm(sign_getdefined('zz'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 14 line=2 name=a file=nosuch.zzz
sign undefine
call S()
sign define 0 text=0
call S()
sign place line=2 name=a
sign define h text=Z linehl=Cursor
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
sign place 4 line=3 name=b group=g2 buffer=1
sign undefine nosuch
echo Norm(sign_jump(1, 'grp', 1))
call S()
sign define a text=
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define e text=\t
sign unplace 3 group=g1 buffer=1
call S()
sign define b text=é texthl=Foo
call S()
echo Norm(sign_jump(1, '', 99))
sign jump
call S()
echo Norm(sign_unplace(''))
call S()
sign place 15 line=1 name=a group=* buffer=1
call S()
sign place 9 line=2 name=a
call S()
sign place 13 line=2 name=a buffer=77
call S()
sign place 21 line=1 name=c buffer=2
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define a text=\ X
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
sign list nosuch
sign place 21 line=1 name=c buffer=2
sign place 4 line=3 name=a group=g1 file=f.zzz
sign jump 1 file=f.zzz
call S()
echo Norm(sign_jump(1, '', 1))
call S()
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
sign define
echo Norm(sign_undefine('fa'))
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
sign unplace
sign define e text=\t
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
call S()
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
sign place 3 line=5 name=c file=f.zzz
sign place 017 line=3 name=a buffer=1
sign define a text=ABC
sign place 21 line=1 name=c buffer=2
echo Norm(sign_unplace('g1', {'id': 4}))
sign define c priority=0
sign define f bad=1
call S()
sign place 15 line=1 name=a group=* buffer=1
call S()
sign place 10 name=a
sign define a text=XY
echo NormP(sign_getplaced(1, {'group': '*'}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace 1
echo Norm(sign_undefine(5))
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
sign unplace 9 name=a
sign unplace 2 file=f.zzz
echo Norm(sign_undefine('nosuch'))
sign undefine b
call S()
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
sign place 6 line=1 name=a priority=50 buffer=1
call S()
sign list
sign define c priority=0
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 14 line=2 name=a file=nosuch.zzz
call S()
sign jump 1 name=a buffer=1
sign define c priority=0
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
sign place 10 name=a
echo NormP(sign_getplaced('', {'lnum': 3}))
sign place 14 line=2 name=a file=nosuch.zzz
call S()
sign define g texthl=
echo Norm(sign_unplace(''))
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign define f bad=1
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 13 line=2 name=a buffer=77
sign place 4 line=3 name=b group=g2 buffer=1
echo Norm(sign_undefine('nosuch'))
sign place 21 line=1 name=c buffer=2
call S()
call sign_define([])
sign unplace 9 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 1 file=f.zzz
call S()
sign place 1 line=5 name=b buffer=1
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
sign undefine b
sign place 7 line=1 name=b priority=3 buffer=1
sign place line=2 name=a
call S()
sign define a text=X
call S()
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
call S()
sign place 3 line=5 name=c file=f.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace *
sign unplace 2 file=f.zzz
sign unplace group=g1
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
echo Norm(sign_unplace('x', 5))
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(0, '', 'a', 1, 'x'))
sign define b text=中
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
echo Norm(sign_getdefined('zz'))
echo Norm(sign_place(3, '', 'a', 1))
sign place 16 line=1 name=a group= buffer=1
call S()
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
sign place 1 line=5 name=b buffer=1
sign place group=zz
call S()
call sign_define(5)
call S()
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
sign place 3 line=5 name=c file=f.zzz
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 4 line=1 name=c group=g1 buffer=1
sign define
call S()
sign place 4 line=3 name=b group=g2 buffer=1
call S()
sign unplace * group=g1 buffer=1
call S()
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
call S()
sign define b text=中
sign define z text=
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
call S()
sign place 15 line=1 name=a group=* buffer=1
call S()
echo Norm(sign_unplace('*', {'buffer': 1}))
sign unplace 3 buffer=7
call S()
sign define c priority=0
echo Norm(sign_unplacelist(1))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
sign define a text=
sign place 2 line=7 name=a buffer=1
sign place 4 line=3 name=b group=g2 buffer=1
sign place 21 line=1 name=c buffer=2
call S()
sign unplace 3 group=g1 buffer=1
call S()
call sign_define([])
echo NormP(sign_getplaced(1, {'id': 'x'}))
sign place 1 line=2 name=a file=f.zzz
echo Norm(sign_getdefined('a'))
call S()
echo Norm(sign_placelist(3))
sign define a text=
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace 9 name=a
call S()
sign list 007
sign list a
sign place 3 name=b buffer=1
sign place 20 line=11 name=a buffer=1
sign place 0 line=1 name=a buffer=1
sign place 11 line=2 name=nosuch buffer=1
sign place 4 line=3 name=a group=g1 file=f.zzz
normal! 5G
sign place 4 line=3 name=a group=g1 file=f.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 9 line=2 name=a
sign place line=2 name=a
sign define g texthl=
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign jump 1
call S()
sign define b text=é texthl=Foo
echo Norm(sign_unplace('*', {'buffer': 1}))
echo NormP(sign_getplaced(1, {'lnum': 0}))
sign place line=2 name=a
sign place 9 line=2 name=a
sign list a
sign define b text=中
sign define b text=é texthl=Foo
sign define a text=\ X
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
sign place 10 name=a
sign place 1 line=2 name=a file=f.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(0, '', 'a', 1, 'x'))
call S()
sign place group=*
sign place 16 line=1 name=a group= buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define e text=\t
sign place line=1
call S()
sign place file=f.zzz
echo Norm(sign_place(3, '', 'a', 1))
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
sign define c priority=20
echo NormP(sign_getplaced(1, 5))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_jump(0, '', 1))
sign unplace * buffer=1
sign place 9 line=2 name=a
call S()
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
sign place 4 line=3 name=a group=g1 file=f.zzz
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace
echo Norm(sign_unplace('grp'))
echo Norm(sign_placelist(3))
sign place 15 line=1 name=a group=* buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, {'lnum': 0}))
call S()
sign place line=2 name=a
call S()
sign place 12 line=0 name=a buffer=1
sign list nosuch
call sign_define('fd', 'notdict')
call S()
sign define
call S()
sign place 2 line=2 name=b buffer=1
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
call S()
sign define e text=\\
call S()
echo Norm(sign_jump(1, 'grp', 1))
echo Norm(sign_jump(1, '', 1))
echo NormP(sign_getplaced(1, {'group': '*'}))
sign undefine nosuch
echo Norm(sign_placelist(3))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign undefine nosuch
call S()
echo NormP(sign_getplaced('', {'lnum': 3}))
sign list
call S()
sign jump 1 group=g1
call S()
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
call S()
sign jump 3 buffer=1
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace 2 file=f.zzz
echo Norm(sign_undefine())
sign place 017 line=3 name=a buffer=1
normal! 5G
call S()
echo Norm(sign_unplace(''))
echo Norm(sign_unplace(''))
sign place 2 line=2 name=b buffer=1
call S()
echo Norm(sign_unplace(''))
echo Norm(sign_jump(1, 'grp', 1))
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
call S()
sign place group=g1
sign unplace * buffer=2
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 10 name=a
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
sign jump 1 name=a buffer=1
call S()
echo NormP(sign_getplaced(1, {'id': 3}))
sign place 7 line=1 name=b priority=3 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace group=* buffer=1
sign unplace 4 group=* buffer=1
sign place 20 line=11 name=a buffer=1
call S()
sign place 7 line=1 name=b priority=3 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 12 line=0 name=a buffer=1
sign unplace group=g1
sign place 4 line=1 name=c group=g1 buffer=1
sign place line=2 name=a
echo Norm(sign_placelist(3))
echo Norm(sign_undefine())
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace('grp'))
sign place 10 name=a
sign place 1 line=5 name=b buffer=1
echo Norm(sign_place(0, '', 'a', 1, 'x'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
call sign_define('fd', 'notdict')
echo Norm(sign_getdefined('a'))
echo Norm(sign_unplace('*', {'buffer': 1}))
sign place 3 line=5 name=c file=f.zzz
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
call S()
echo NormP(sign_getplaced(1, {'lnum': 0}))
sign place line=2 name=a
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign undefine a
sign define c text=>> priority=5
sign place 4 line=3 name=a group=g1 file=f.zzz
2
sign place 3 name=b buffer=1
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign place 017 line=3 name=a buffer=1
sign define
sign jump
sign place 10 name=a
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
echo NormP(sign_getplaced(1, {'id': 'x'}))
call S()
sign place 7 line=1 name=b priority=3 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
echo NormP(sign_getplaced('', {'lnum': 3}))
sign define z text=
sign unplace * buffer=1
call sign_define(5)
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define c text=>> priority=5
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
sign define c priority=20
sign place 1 line=5 name=b buffer=1
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
sign place 20 line=11 name=a buffer=1
call S()
sign place 5 line=99 name=a buffer=1
call S()
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
sign place 3 name=a file=f.zzz
sign place 11 line=2 name=nosuch buffer=1
sign place 1 line=5 name=b buffer=1
echo NormP(sign_getplaced(1, {'id': 'x'}))
sign define d icon=x.png text=!
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace 3 group=g1 buffer=1
call S()
sign define a
call S()
sign define a text=XY
sign define a text=X\ 
call S()
echo Norm(sign_unplace('x', 5))
sign place 7 line=1 name=b priority=3 buffer=1
echo Norm(sign_undefine())
sign place 20 line=11 name=a buffer=1
2
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 1 line=2 name=a file=f.zzz
call S()
sign define d icon=x.png text=!
call S()
sign place 017 line=3 name=a buffer=1
call S()
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
call S()
sign place 12 line=0 name=a buffer=1
sign place group=*
call S()
echo NormP(sign_getplaced(1, {'id': 'x'}))
sign define a text=X
sign place 2 line=7 name=a buffer=1
sign unplace 1
sign place 6 line=1 name=a priority=50 buffer=1
call S()
echo Norm(sign_unplacelist(1))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced('', {'lnum': 3}))
sign place 21 line=1 name=c buffer=2
sign place 3 name=a file=f.zzz
call S()
echo Norm(sign_undefine('nosuch'))
echo Norm(sign_undefine('fa'))
call S()
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
call S()
sign define c priority=0
sign place 3 line=5 name=c file=f.zzz
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
sign define b text=é texthl=Foo
sign place 2 line=7 name=a buffer=1
call S()
normal! 5G
echo Norm(sign_unplacelist(1))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define g texthl=
call S()
sign unplace 5 buffer=1 x
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define g texthl=
call S()
sign place 4 line=3 name=a group=g1 file=f.zzz
call S()
sign undefine nosuch
sign place 11 line=2 name=nosuch buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 1 name=a buffer=1
sign place 1 line=2 name=a file=f.zzz
sign place group=* buffer=1
sign place 1 line=2 name=a file=f.zzz
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(3, '', 'a', 1))
echo Norm(sign_undefine())
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
call S()
sign place 5 line=99 name=a buffer=1
sign place group=g1
echo Norm(sign_unplace('', {'buffer': 99}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define c text=>> priority=5
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
sign place 0 line=1 name=a buffer=1
call S()
sign place 21 line=1 name=c buffer=2
call S()
sign place 11 line=2 name=nosuch buffer=1
sign define a
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
echo Norm(sign_placelist(3))
call S()
sign place 0 line=1 name=a buffer=1
call S()
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define c priority=0
sign define c priority=20
call S()
sign place line=2 name=a
call S()
sign place 12 line=0 name=a buffer=1
sign place 1 line=2 name=a file=f.zzz
call S()
sign define c priority=0
sign place 4 line=3 name=a group=g1 file=f.zzz
sign place 3 name=b buffer=1
call S()
sign place 16 line=1 name=a group= buffer=1
sign place 3 name=b buffer=1
sign place 11 line=2 name=nosuch buffer=1
sign define 0 text=0
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, {'id': 3}))
call S()
sign define a text=X
sign place 16 line=1 name=a group= buffer=1
echo Norm(sign_unplace(''))
sign unplace 1 line=2
sign place 1 line=5 name=b buffer=1
call S()
sign define b text=é texthl=Foo
sign place 16 line=1 name=a group= buffer=1
call S()
sign define b text=中
echo Norm(sign_unplace('grp'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 12 line=0 name=a buffer=1
call S()
sign place 11 line=2 name=nosuch buffer=1
echo Norm(sign_undefine('fa'))
sign place 3 name=a file=f.zzz
call S()
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
sign define a text=
sign define h text=Z linehl=Cursor
sign undefine c
call S()
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
echo Norm(sign_place(3, '', 'a', 1))
sign unplace 4 group=* buffer=1
sign place line=2 name=a
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
echo Norm(sign_undefine(5))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 20 line=11 name=a buffer=1
sign place line=1
sign jump 2 group=g2 buffer=1
sign unplace * group=* buffer=1
call S()
echo Norm(sign_undefine(5))
echo NormP(sign_getplaced(1, 5))
sign define a text=X\ 
call S()
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
call S()
call sign_define('fd', 'notdict')
call S()
sign define a text=X\ 
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign define a text=XY
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 14 line=2 name=a file=nosuch.zzz
echo Norm(sign_jump(1, 'grp', 1))
call S()
sign place 11 line=2 name=nosuch buffer=1
sign place 0 line=1 name=a buffer=1
sign place 017 line=3 name=a buffer=1
sign unplace 99
sign place 15 line=1 name=a group=* buffer=1
sign jump 1 buffer=1
sign place line=2 name=a
call sign_define('', {})
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_unplace('g1', {'id': 4}))
call S()
sign unplace * group=g1 buffer=1
call S()
sign define a text=ABC
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
sign define a text=XY
echo Norm(sign_jump(1, '', 1))
call S()
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 8 group=g1 buffer=2
sign unplace * buffer=2
sign place
sign place 15 line=1 name=a group=* buffer=1
call S()
echo Norm(sign_unplace(''))
sign define a text=XY
call S()
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
sign place 12 line=0 name=a buffer=1
echo Norm(sign_unplace('', {'buffer': 99}))
sign place 13 line=2 name=a buffer=77
call S()
echo Norm(sign_unplace('grp'))
echo Norm(sign_place(0, '', 'a', 1, 'x'))
sign place 20 line=11 name=a buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
echo Norm(sign_unplace('*'))
call sign_define('', {})
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
sign define c text=>> priority=5
sign place 9 line=2 name=a
sign place 3 name=b buffer=1
call S()
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign place 3 name=b buffer=1
echo NormP(sign_getplaced(1, 5))
sign unplace 5 buffer=1 x
sign define z text=
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define(5)
echo Norm(sign_jump(1, '', 1))
call S()
sign list a
sign jump 1 group=g1 file=g.zzz
call S()
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
sign define z text=
call S()
sign unplace * group=g1 buffer=1
call S()
sign place 5 line=99 name=a buffer=1
sign place 20 line=11 name=a buffer=1
call S()
sign place file=f.zzz
sign place 14 line=2 name=a file=nosuch.zzz
sign place 21 line=1 name=c buffer=2
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_undefine('nosuch'))
echo Norm(sign_unplace('*', {'buffer': 1}))
echo Norm(sign_unplace(5))
call S()
echo NormP(sign_getplaced(1, {'id': 3}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 1 name=a buffer=1
echo Norm(sign_unplace(5))
call S()
sign define 007 text=7
call S()
sign place 1 line=2 name=a file=f.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace 4 group=* buffer=1
sign place group= buffer=1
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 1 group=g1 file=g.zzz
call S()
sign jump 8 group=g1 buffer=2
call S()
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
sign jump 1 file=f.zzz
sign unplace 4 group=* buffer=1
call S()
sign place 14 line=2 name=a file=nosuch.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_jump(1, 'grp', 1))
sign place 15 line=1 name=a group=* buffer=1
2
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
echo Norm(sign_unplace('x', 5))
echo Norm(sign_unplace('', {'id': 0}))
sign place 11 line=2 name=nosuch buffer=1
call S()
call sign_define('', {})
sign place 3 name=a file=f.zzz
call S()
sign place 20 line=11 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign unplace 1 line=2
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
sign place 3 name=a file=f.zzz
echo NormP(sign_getplaced(1, {'id': 3}))
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
echo Norm(sign_unplace('grp'))
sign define b text=é texthl=Foo
call S()
sign place 14 line=2 name=a file=nosuch.zzz
sign place 2 line=2 name=b buffer=1
sign unplace 4 group=* buffer=1
call S()
sign place 13 line=2 name=a buffer=77
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign undefine a
echo Norm(sign_jump(1, '', 99))
sign place 1 line=5 name=b buffer=1
call S()
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
echo Norm(sign_unplace('x', 5))
sign define c priority=20
sign place 21 line=1 name=c buffer=2
call S()
sign place group=* buffer=1
call S()
echo Norm(sign_unplace('grp'))
call S()
sign define b text=中
sign define b text=中
call S()
sign jump 1 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define 0 text=0
sign define
call S()
sign list
sign place 017 line=3 name=a buffer=1
sign place 21 line=1 name=c buffer=2
call S()
sign define c linehl=Bar numhl=Baz culhl=Qux
call S()
echo Norm(sign_unplace('x', 5))
call S()
sign place file=f.zzz
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign place 0 line=1 name=a buffer=1
call S()
echo Norm(sign_placelist(3))
sign unplace group=g1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace(''))
echo Norm(sign_getdefined('zz'))
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
sign define c linehl=Bar numhl=Baz culhl=Qux
call S()
sign place 21 line=1 name=c buffer=2
call S()
call sign_define('', {})
call S()
sign unplace 5 buffer=1 x
sign define a text=ABC
call S()
call sign_define('', {})
sign place 4 line=1 name=c group=g1 buffer=1
sign place name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define
sign undefine
call S()
sign place 1 line=2 name=a file=f.zzz
call S()
echo Norm(sign_jump(1, '', 1))
call S()
echo Norm(sign_undefine())
call S()
sign define c linehl=Bar numhl=Baz culhl=Qux
call S()
echo NormP(sign_getplaced(1, {'lnum': 0}))
sign place 16 line=1 name=a group= buffer=1
call S()
call sign_define(5)
call S()
sign place 15 line=1 name=a group=* buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place buffer=1
sign place 5 line=99 name=a buffer=1
call S()
echo Norm(sign_unplace('', {'id': 0}))
call S()
sign unplace 5 buffer=1 x
call S()
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
call S()
sign unplace 1 buffer=1
call S()
sign unplace 9 name=a
sign define a
sign place 0 line=1 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 3 line=5 name=c file=f.zzz
sign define a text=
call S()
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
sign place line=2 name=a
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
call S()
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
sign define h text=Z linehl=Cursor
sign unplace * buffer=1
sign place 4 line=3 name=b group=g2 buffer=1
echo Norm(sign_getdefined('zz'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 3 name=a file=f.zzz
sign define 0 text=0
call S()
sign place 10 name=a
call S()
sign unplace * buffer=1
echo Norm(sign_undefine(5))
sign place 21 line=1 name=c buffer=2
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign jump 2 group=g2 buffer=1
call S()
sign define c text=>> priority=5
sign define a text=X\ 
call S()
sign define c priority=20
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place line=2 name=a
sign place 2 line=2 name=b buffer=1
echo NormP(sign_getplaced(1, {'group': '*'}))
sign define z text=
call sign_define(5)
echo Norm(sign_jump(1, '', 1))
call S()
sign place 13 line=2 name=a buffer=77
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define e text=\t
echo Norm(sign_unplace('g1', {'id': 4}))
sign unplace * group=g1 buffer=1
call S()
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
call S()
sign place 4 line=3 name=b group=g2 buffer=1
call S()
sign jump 1 file=f.zzz
sign place 14 line=2 name=a file=nosuch.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 1 buffer=1
call S()
sign list
echo Norm(sign_placelist(3))
call S()
sign undefine a
call sign_define('', {})
sign place file=f.zzz
call S()
echo Norm(sign_unplace('*'))
sign place 14 line=2 name=a file=nosuch.zzz
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
call S()
sign place 2 line=7 name=a buffer=1
sign define d icon=x.png text=!
sign define c priority=0
echo NormP(sign_getplaced(1, {'lnum': 0}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace('x', 5))
call S()
sign place 20 line=11 name=a buffer=1
sign place 3 name=b buffer=1
call S()
sign define a text=X
sign place line=2 name=a
echo NormP(sign_getplaced('', {'lnum': 3}))
sign define a text=X\ 
sign place 5 line=99 name=a buffer=1
call S()
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
call S()
sign place 9 line=2 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
echo NormP(sign_getplaced(1, {'group': '*'}))
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
echo NormP(sign_getplaced(1, {'id': 'x'}))
sign place 2 line=7 name=a buffer=1
sign undefine nosuch
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
sign define e text=\\
sign jump 1 name=a buffer=1
echo Norm(sign_placelist(3))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define b text=é texthl=Foo
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
sign place 7 line=1 name=b priority=3 buffer=1
echo Norm(sign_getdefined('a'))
call S()
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign place line=2 name=a
call S()
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
sign place buffer=9
call S()
echo Norm(sign_unplacelist(1))
call S()
sign place 5 line=99 name=a buffer=1
sign define g texthl=
call S()
sign place 14 line=2 name=a file=nosuch.zzz
echo Norm(sign_unplace('*'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 1 line=2 name=a file=f.zzz
sign unplace 4 group=* buffer=1
echo Norm(sign_getdefined('zz'))
sign place line=1
call S()
sign define f bad=1
sign place group=zz
echo Norm(sign_jump(1, 'grp', 1))
sign define g texthl=
echo Norm(sign_jump(1, '', 99))
call S()
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
sign define h text=Z linehl=Cursor
sign jump 1 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 2 line=2 name=b buffer=1
echo Norm(sign_unplace(''))
sign define e text=\\
call S()
sign place 4 line=1 name=c group=g1 buffer=1
call S()
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
call S()
echo Norm(sign_unplace('', {'id': 0}))
call S()
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
echo Norm(sign_jump(1, '', 1))
call S()
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
sign unplace 9 name=a
call S()
sign define 0 text=0
sign unplace 9 name=a
call S()
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
echo Norm(sign_jump(1, '', 1))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 15 line=1 name=a group=* buffer=1
call S()
echo Norm(sign_place(0, '', 'a', 1, 'x'))
call S()
call sign_define(5)
call S()
sign place line=2 name=a
sign place 4 line=1 name=c group=g1 buffer=1
sign define b text=é texthl=Foo
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
sign place 3 name=b buffer=1
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 2 line=7 name=a buffer=1
call S()
sign place 20 line=11 name=a buffer=1
call S()
echo Norm(sign_undefine())
sign unplace * group=* buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place
echo NormP(sign_getplaced(1, {'lnum': 0}))
call S()
sign place 6 line=1 name=a priority=50 buffer=1
call S()
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
call S()
sign undefine b
call S()
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
echo Norm(sign_undefine('nosuch'))
sign unplace * buffer=1
call S()
sign unplace * buffer=1
echo NormP(sign_getplaced(1, {'lnum': 2}))
call S()
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
sign place 13 line=2 name=a buffer=77
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_placelist(3))
echo NormP(sign_getplaced(1, 5))
call S()
sign define e text=\t
echo NormP(sign_getplaced(99))
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
echo Norm(sign_unplace('*'))
call S()
sign place 13 line=2 name=a buffer=77
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place group=zz
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace(5))
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
call sign_define('', {})
sign define z text=
sign place 4 line=3 name=b group=g2 buffer=1
echo Norm(sign_unplace('*'))
sign define f bad=1
call S()
echo Norm(sign_jump(1, '', 1))
call S()
sign define f bad=1
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 12 line=0 name=a buffer=1
call S()
sign list 007
sign place 21 line=1 name=c buffer=2
call S()
echo Norm(sign_jump(0, '', 1))
sign place 20 line=11 name=a buffer=1
call S()
echo NormP(sign_getplaced(99))
sign undefine a
sign unplace * buffer=1
call S()
sign define f bad=1
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
echo Norm(sign_unplace('*', {'buffer': 1}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace 99
sign place 20 line=11 name=a buffer=1
call S()
sign place file=f.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 017 line=3 name=a buffer=1
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
sign define c text=>> priority=5
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
call S()
sign place 2 line=2 name=b buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_unplace('g1', {'id': 4}))
call S()
sign place 7 line=1 name=b priority=3 buffer=1
echo NormP(sign_getplaced(1, {'id': 3}))
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
call S()
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
sign define h text=Z linehl=Cursor
sign place 16 line=1 name=a group= buffer=1
call S()
sign place 4 line=1 name=c group=g1 buffer=1
sign place group=g1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 6 line=1 name=a priority=50 buffer=1
call S()
call sign_define('fd', 'notdict')
echo Norm(sign_place(0, '', 'a', 1, 'x'))
sign define c priority=20
sign define 0 text=0
call S()
echo Norm(sign_place(0, '', 'a', 1, 'x'))
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
call sign_define('', {})
sign place 12 line=0 name=a buffer=1
sign place 14 line=2 name=a file=nosuch.zzz
call S()
echo Norm(sign_jump(1, '', 99))
call S()
sign unplace 3 group=g1 buffer=1
sign define c priority=0
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_jump(1, '', 99))
call S()
sign define 0 text=0
call S()
sign place 10 name=a
echo Norm(sign_getdefined('a'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_placelist(3))
sign define h text=Z linehl=Cursor
sign place 20 line=11 name=a buffer=1
echo Norm(sign_place(3, '', 'a', 1))
echo Norm(sign_jump(1, '', 99))
sign unplace 2 file=f.zzz
echo Norm(sign_undefine('nosuch'))
sign place buffer=9
sign define a text=\ X
sign place 16 line=1 name=a group= buffer=1
sign place file=f.zzz
call S()
echo NormP(sign_getplaced('', {'lnum': 3}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign jump 2 group=g2 buffer=1
sign place 7 line=1 name=b priority=3 buffer=1
sign define a text=XY
sign place group=*
call S()
echo Norm(sign_unplace(''))
call S()
echo Norm(sign_undefine(5))
call S()
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
sign place 14 line=2 name=a file=nosuch.zzz
sign place 14 line=2 name=a file=nosuch.zzz
sign jump 1
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
sign place 1 line=5 name=b buffer=1
call S()
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
sign define g texthl=
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 3 name=a file=f.zzz
echo NormP(sign_getplaced(99))
sign place 11 line=2 name=nosuch buffer=1
sign unplace *
normal! 5G
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 4 line=1 name=c group=g1 buffer=1
sign place 9 line=2 name=a
call S()
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
sign place 017 line=3 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign unplace 4 group=* buffer=1
sign unplace 3 buffer=7
sign place 11 line=2 name=nosuch buffer=1
sign define
sign place 20 line=11 name=a buffer=1
sign place 9 line=2 name=a
sign undefine a
echo Norm(sign_placelist(3))
call S()
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
call S()
sign place 6 line=1 name=a priority=50 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign undefine b
call S()
sign define f bad=1
echo Norm(sign_jump(1, '', 1))
sign place 14 line=2 name=a file=nosuch.zzz
sign place 6 line=1 name=a priority=50 buffer=1
sign define a text=XY
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_jump(1, '', 99))
sign define a text=X\ 
sign define g texthl=
call S()
sign define e text=\\
call S()
sign unplace 3 buffer=7
sign place 2 line=2 name=b buffer=1
echo Norm(sign_unplace(5))
echo Norm(sign_undefine('nosuch'))
sign unplace 4 group=* buffer=1
sign unplace 3 group=g1 buffer=1
echo Norm(sign_jump(1, 'grp', 1))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place line=2 name=a
sign place 0 line=1 name=a buffer=1
sign place 20 line=11 name=a buffer=1
sign define d icon=x.png text=!
sign unplace 1 buffer=1
call S()
sign define a text=X\ 
sign unplace *
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
sign define a text=X
echo Norm(sign_undefine(5))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 16 line=1 name=a group= buffer=1
call S()
sign unplace group=g1
sign jump 1 group=g1 file=g.zzz
call S()
echo Norm(sign_unplace('g1', {'id': 4}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 5 line=99 name=a buffer=1
sign place 5 line=99 name=a buffer=1
sign place 6 line=1 name=a priority=50 buffer=1
call S()
sign place 017 line=3 name=a buffer=1
call S()
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
sign define 0 text=0
call S()
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
sign unplace * group=* buffer=1
sign unplace * buffer=2
call sign_define(5)
sign place 3 name=a file=f.zzz
call S()
sign define a text=X\ 
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
sign unplace 3 group=g1 buffer=1
call S()
sign place 1 line=5 name=b buffer=1
echo Norm(sign_unplace(''))
sign place 10 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
call sign_define('fd', 'notdict')
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 1 group=g1
sign place 017 line=3 name=a buffer=1
echo Norm(sign_unplace(5))
sign place 1 line=5 name=b buffer=1
call S()
sign place 3 name=a file=f.zzz
sign place 2 line=7 name=a buffer=1
call S()
call sign_define(5)
sign place 16 line=1 name=a group= buffer=1
echo Norm(sign_unplace(5))
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
sign jump 1 name=a buffer=1
sign undefine
echo Norm(sign_undefine('fa'))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(0, '', 'a', 1, 'x'))
call S()
echo NormP(sign_getplaced(1, {'group': '*'}))
sign undefine c
echo Norm(sign_unplace('', {'buffer': 99}))
call sign_define(5)
echo NormP(sign_getplaced(1, {'id': 3}))
sign define z text=
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
sign place 4 line=3 name=a group=g1 file=f.zzz
sign define d icon=x.png text=!
call S()
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
echo Norm(sign_unplace('x', 5))
call S()
sign jump 2 group=g2 buffer=1
sign define a text=XY
echo Norm(sign_unplace('x', 5))
sign define b text=中
sign place 7 line=1 name=b priority=3 buffer=1
echo Norm(sign_undefine('nosuch'))
echo NormP(sign_getplaced(1, {'lnum': 2}))
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
sign undefine c
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign list
sign place name=a
call S()
echo Norm(sign_undefine('nosuch'))
sign unplace 4 group=g1 buffer=1
echo Norm(sign_jump(0, '', 1))
sign place 13 line=2 name=a buffer=77
sign place 16 line=1 name=a group= buffer=1
echo NormP(sign_getplaced(1, 5))
call S()
sign define c text=>> priority=5
call S()
echo Norm(sign_placelist(3))
echo NormP(sign_getplaced(99))
call S()
echo Norm(sign_jump(1, 'grp', 1))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define z text=
sign place 4 line=3 name=b group=g2 buffer=1
sign unplace 3 buffer=7
call S()
echo NormP(sign_getplaced(1, {'lnum': 2}))
sign define h text=Z linehl=Cursor
call S()
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 3 name=b buffer=1
echo Norm(sign_unplace('', {'id': 0}))
echo Norm(sign_undefine('fa'))
sign place 6 line=1 name=a priority=50 buffer=1
call S()
sign place 12 line=0 name=a buffer=1
echo NormP(sign_getplaced(99))
call S()
sign define c text=>> priority=5
sign place group=*
sign place 9 line=2 name=a
sign unplace 9 name=a
sign define
call S()
sign place 5 line=99 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define h text=Z linehl=Cursor
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
sign place 4 line=1 name=c group=g1 buffer=1
sign place 4 line=3 name=b group=g2 buffer=1
call S()
echo Norm(sign_jump(1, '', 99))
sign unplace 99
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define f bad=1
echo NormP(sign_getplaced(1, {'group': '*'}))
echo Norm(sign_unplacelist(1))
sign place 017 line=3 name=a buffer=1
sign place 4 line=3 name=a group=g1 file=f.zzz
sign jump 1 group=g1 file=g.zzz
call S()
echo Norm(sign_jump(0, '', 1))
sign list
sign place 20 line=11 name=a buffer=1
call S()
sign place 017 line=3 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 2 line=7 name=a buffer=1
call S()
sign define c priority=20
sign define d icon=x.png text=!
sign unplace 4 group=* buffer=1
echo Norm(sign_unplacelist(1))
sign define e text=\\
sign define a text=X
sign define a text=X
call S()
sign list a
echo NormP(sign_getplaced(1, 5))
sign place 7 line=1 name=b priority=3 buffer=1
call S()
sign place 2 line=7 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo NormP(sign_getplaced(1, {'id': 'x'}))
echo NormP(sign_getplaced(1, {'id': 'x'}))
sign define d icon=x.png text=!
call S()
sign place 3 name=a file=f.zzz
sign define a text=XY
sign place 017 line=3 name=a buffer=1
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
echo NormP(sign_getplaced(99))
echo Norm(sign_unplace('', {'buffer': 99}))
call S()
sign define g texthl=
call S()
sign jump 2 group=g2 buffer=1
call S()
echo Norm(sign_place(3, '', 'a', 1, {'lnum': 0}))
sign place 2 line=2 name=b buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 1 line=5 name=b buffer=1
echo Norm(sign_undefine())
sign place 12 line=0 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
sign unplace 1 buffer=1
call S()
sign place 3 name=b buffer=1
call S()
sign place group=g1
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
sign unplace * buffer=2
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 21 line=1 name=c buffer=2
call S()
sign define a text=
sign place 1 line=2 name=a file=f.zzz
call S()
sign place 2 line=2 name=b buffer=1
sign unplace 1 buffer=1
call S()
echo Norm(sign_placelist(3))
sign place 11 line=2 name=nosuch buffer=1
sign place 6 line=1 name=a priority=50 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace(''))
call S()
sign place 10 name=a
call sign_define([])
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 13 line=2 name=a buffer=77
echo Norm(sign_unplace('g1', {'id': 4}))
call sign_define([])
echo Norm(sign_unplace(5))
sign define b text=中
call S()
sign place 3 name=a file=f.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 13 line=2 name=a buffer=77
echo NormP(sign_getplaced(1, 5))
call S()
sign place 16 line=1 name=a group= buffer=1
sign unplace *
sign place 7 line=1 name=b priority=3 buffer=1
sign unplace 1 line=2
echo NormP(sign_getplaced(1, {'id': 'x'}))
call S()
sign place 21 line=1 name=c buffer=2
sign define e text=\t
call sign_define([])
sign place line=2 name=a
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_jump(1, '', 1))
call S()
sign place group=* buffer=1
sign place 3 name=b buffer=1
call S()
sign place 14 line=2 name=a file=nosuch.zzz
call S()
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
sign define d icon=x.png text=!
sign unplace 4 group=* buffer=1
echo Norm(sign_unplace('g1', {'id': 4}))
sign define a text=X
sign jump
echo Norm(sign_placelist(3))
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
echo Norm(sign_jump(0, '', 1))
call S()
sign define a text=X
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 12 line=0 name=a buffer=1
sign place 7 line=1 name=b priority=3 buffer=1
echo Norm(sign_jump(1, '', 1))
echo Norm(sign_undefine())
sign place 11 line=2 name=nosuch buffer=1
echo Norm(sign_unplace('*', {'buffer': 1}))
call S()
sign place line=2 name=a
call S()
echo Norm(sign_placelist(3))
call S()
call sign_define('fd', 'notdict')
sign place 16 line=1 name=a group= buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define(5)
call S()
echo Norm(sign_place(3, '', 'a', 1))
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
call S()
echo NormP(sign_getplaced(1, {'lnum': 0}))
sign place 3 line=5 name=c file=f.zzz
sign define a text=
call S()
sign place 3 name=a file=f.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 5 line=99 name=a buffer=1
sign jump 2 group=g2 buffer=1
2
sign place 1 line=5 name=b buffer=1
sign list 007
echo Norm(sign_unplace('x', 5))
sign place 11 line=2 name=nosuch buffer=1
echo NormP(sign_getplaced(1, 5))
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign undefine c
echo NormP(sign_getplaced(1, {'lnum': 2}))
sign place group=zz
call S()
sign define c priority=0
call S()
sign place 9 line=2 name=a
sign define a text=X
call S()
sign place 5 line=99 name=a buffer=1
echo Norm(sign_getdefined('a'))
call sign_define(5)
echo NormP(sign_getplaced(1, {'group': '*'}))
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
sign define d icon=x.png text=!
echo Norm(sign_undefine())
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 2 line=7 name=a buffer=1
sign place 12 line=0 name=a buffer=1
2
call S()
sign place 5 line=99 name=a buffer=1
sign place 017 line=3 name=a buffer=1
sign place 6 line=1 name=a priority=50 buffer=1
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
sign place 5 line=99 name=a buffer=1
sign define c text=>> priority=5
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define g texthl=
sign place group=zz
call S()
sign place line=1
sign place 0 line=1 name=a buffer=1
sign place 15 line=1 name=a group=* buffer=1
sign place group=g1 buffer=1
sign unplace 3 group=g1 buffer=1
call S()
sign place 4 line=3 name=a group=g1 file=f.zzz
sign place buffer=1
sign undefine nosuch
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define f bad=1
sign define z text=
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign define z text=
call S()
sign define 0 text=0
call S()
echo Norm(sign_jump(0, '', 1))
call S()
sign define z text=
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
sign place 1 line=5 name=b buffer=1
sign place 13 line=2 name=a buffer=77
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_undefine())
sign unplace 1 line=2
call S()
echo Norm(sign_unplace(''))
call sign_define(5)
call S()
call sign_define(5)
call S()
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
sign place name=a
call S()
sign place group=zz
sign jump 1 file=f.zzz
sign define g texthl=
sign define e text=\t
call S()
echo Norm(sign_unplace(5))
echo Norm(sign_jump(1, '', 1))
sign define e text=\\
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace 3 group=g1 buffer=1
sign define b text=é texthl=Foo
call S()
sign jump 1 name=a buffer=1
sign place 1 line=2 name=a file=f.zzz
sign place 3 name=a file=f.zzz
sign define h text=Z linehl=Cursor
call S()
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define e text=\t
sign define a text=ABC
sign undefine a
sign place 4 line=3 name=b group=g2 buffer=1
call S()
echo Norm(sign_undefine(5))
call S()
echo Norm(sign_unplace('x', 5))
call S()
sign place 14 line=2 name=a file=nosuch.zzz
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
sign place name=a
sign place 3 name=b buffer=1
sign place 3 line=5 name=c file=f.zzz
sign define f bad=1
echo Norm(sign_unplacelist(1))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a
echo NormP(sign_getplaced(1, {'lnum': 0}))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 3 line=5 name=c file=f.zzz
echo Norm(sign_undefine('fa'))
sign define a text=ABC
call S()
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place line=1
sign place 20 line=11 name=a buffer=1
call S()
echo Norm(sign_unplacelist(1))
sign define e text=\\
sign unplace 5 buffer=1 x
call S()
sign define e text=\t
call S()
echo Norm(sign_jump(0, '', 1))
sign place 6 line=1 name=a priority=50 buffer=1
call S()
sign define a text=X
call S()
echo Norm(sign_getdefined('zz'))
sign define d icon=x.png text=!
sign define c linehl=Bar numhl=Baz culhl=Qux
sign place 6 line=1 name=a priority=50 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(99))
sign define h text=Z linehl=Cursor
normal! 5G
call S()
sign place 1 line=5 name=b buffer=1
call S()
sign unplace 1 buffer=1
sign place line=2 name=a
call S()
echo Norm(sign_jump(0, '', 1))
sign place 21 line=1 name=c buffer=2
sign place group=g1 buffer=1
echo Norm(sign_unplace('', {'buffer': 99}))
echo NormP(sign_getplaced(1, {'lnum': 2}))
sign define
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
call S()
echo Norm(sign_getdefined('zz'))
echo NormP(sign_getplaced(1, {'lnum': 0}))
sign define
sign define c linehl=Bar numhl=Baz culhl=Qux
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
call S()
sign unplace * group=g1 buffer=1
echo Norm(sign_place(3, '', 'a', 1))
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
sign place 11 line=2 name=nosuch buffer=1
sign place 7 line=1 name=b priority=3 buffer=1
call S()
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
sign define 007 text=7
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
echo NormP(sign_getplaced(1, {'id': 3}))
call S()
sign place 13 line=2 name=a buffer=77
call S()
sign define a text=\ X
sign define e text=\\
call S()
sign place 5 line=99 name=a buffer=1
sign place group= buffer=1
sign place 017 line=3 name=a buffer=1
sign define 0 text=0
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 16 line=1 name=a group= buffer=1
sign define c priority=20
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, {'lnum': 2}))
echo Norm(sign_placelist(3))
sign place line=1
sign define b text=中
sign place 9 line=2 name=a
echo Norm(sign_unplacelist(1))
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
sign define f bad=1
sign place 14 line=2 name=a file=nosuch.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 11 line=2 name=nosuch buffer=1
normal! 5G
sign unplace * buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=XY
sign define a text=X
sign place 14 line=2 name=a file=nosuch.zzz
sign place 0 line=1 name=a buffer=1
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
call S()
sign place buffer=1
sign list nosuch
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
sign place 2 line=2 name=b buffer=1
call S()
echo Norm(sign_unplace('', {'id': 0}))
sign place group=g1 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
sign undefine a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, {'lnum': 0}))
echo Norm(sign_undefine('nosuch'))
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
sign place 12 line=0 name=a buffer=1
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
echo Norm(sign_unplacelist(1))
call S()
sign define
call S()
echo NormP(sign_getplaced(1, {'group': '*'}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
sign define 0 text=0
sign define d icon=x.png text=!
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 15 line=1 name=a group=* buffer=1
sign unplace * buffer=2
call S()
echo Norm(sign_unplace('grp'))
sign jump 99 buffer=1
sign unplace 4 group=g1 buffer=1
call S()
sign unplace 4 group=g1 buffer=1
call S()
echo Norm(sign_unplace('g1', {'id': 4}))
call S()
sign place 21 line=1 name=c buffer=2
sign unplace 1 line=2
sign place buffer=9
sign place 11 line=2 name=nosuch buffer=1
call S()
echo Norm(sign_unplace('', {'id': 0}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 10 name=a
sign jump 99 buffer=1
call S()
sign undefine a
call S()
sign place 3 line=5 name=c file=f.zzz
sign define e text=\\
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 15 line=1 name=a group=* buffer=1
sign place line=1
2
echo Norm(sign_getdefined('zz'))
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
call S()
echo Norm(sign_undefine('nosuch'))
sign define b text=中
call S()
sign define h text=Z linehl=Cursor
call S()
sign define
call S()
sign place 11 line=2 name=nosuch buffer=1
sign place 12 line=0 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
call S()
sign define h text=Z linehl=Cursor
sign define c linehl=Bar numhl=Baz culhl=Qux
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 0 line=1 name=a buffer=1
sign place buffer=9
call S()
echo NormP(sign_getplaced(1, {'group': '*'}))
sign jump 8 group=g1 buffer=2
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define c linehl=Bar numhl=Baz culhl=Qux
call S()
sign place 13 line=2 name=a buffer=77
sign place 11 line=2 name=nosuch buffer=1
call sign_define('', {})
sign place 4 line=3 name=a group=g1 file=f.zzz
call S()
sign place 3 line=5 name=c file=f.zzz
sign place 7 line=1 name=b priority=3 buffer=1
echo NormP(sign_getplaced(99))
sign place group=g1 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define h text=Z linehl=Cursor
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
echo NormP(sign_getplaced(1, {'id': 3}))
call sign_define(5)
echo NormP(sign_getplaced('', {'lnum': 3}))
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
sign unplace group=g1
echo Norm(sign_unplace('x', 5))
call S()
echo Norm(sign_getdefined('zz'))
call S()
echo NormP(sign_getplaced(1, 5))
sign place 15 line=1 name=a group=* buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define 007 text=7
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
echo NormP(sign_getplaced(99))
sign undefine c
sign define g texthl=
call S()
sign define e text=\\
call S()
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
echo NormP(sign_getplaced(1, {'id': 3}))
sign jump 1 group=g1 file=g.zzz
echo Norm(sign_jump(0, '', 1))
call sign_define('', {})
call S()
echo Norm(sign_place(0, 'grp', 'b', 'f.zzz', {'lnum': 2}))
echo NormP(sign_getplaced(1, {'id': 3}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place group= buffer=1
call S()
sign define a
sign place 3 name=a file=f.zzz
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 2 line=2 name=b buffer=1
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
call S()
echo Norm(sign_undefine(5))
sign unplace 3 group=g1 buffer=1
sign place 017 line=3 name=a buffer=1
call S()
sign place 13 line=2 name=a buffer=77
sign place 4 line=1 name=c group=g1 buffer=1
sign define c linehl=Bar numhl=Baz culhl=Qux
call S()
sign unplace 4 group=g1 buffer=1
sign undefine
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 1 line=2 name=a file=f.zzz
call S()
sign place 2 line=2 name=b buffer=1
sign unplace * group=* buffer=1
call S()
echo NormP(sign_getplaced(1, {'lnum': 2}))
call S()
echo NormP(sign_getplaced(1, {'group': '*'}))
sign unplace 1
sign place 6 line=1 name=a priority=50 buffer=1
sign define a text=ABC
call S()
sign place group=g1 buffer=1
echo NormP(sign_getplaced(1, {'lnum': 0}))
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
sign jump 3 buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo NormP(sign_getplaced('f.zzz', {'group': 'g1'}))
sign place 0 line=1 name=a buffer=1
call S()
sign place 3 line=5 name=c file=f.zzz
sign unplace
call S()
echo Norm(sign_unplacelist(1))
sign define a text=\ X
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 2 line=7 name=a buffer=1
call S()
sign place 21 line=1 name=c buffer=2
call S()
echo Norm(sign_unplace('*'))
sign define 007 text=7
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
sign define c priority=0
sign define g texthl=
sign define a text=ABC
sign place 017 line=3 name=a buffer=1
sign undefine nosuch
echo Norm(sign_jump(1, 'grp', 1))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define c text=>> priority=5
call S()
sign place line=2 name=a
sign place 3 line=5 name=c file=f.zzz
call sign_define(5)
sign place 10 name=a
sign place 6 line=1 name=a priority=50 buffer=1
sign define a text=
sign place line=2 name=a
sign place 2 line=2 name=b buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 4 line=3 name=b group=g2 buffer=1
sign list
sign place 1 line=5 name=b buffer=1
call S()
sign unplace 3 buffer=7
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 9 line=2 name=a
call S()
sign place 13 line=2 name=a buffer=77
echo Norm(sign_unplace(''))
echo Norm(sign_undefine('nosuch'))
call S()
echo NormP(sign_getplaced('', {'lnum': 3}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_placelist(3))
sign place 017 line=3 name=a buffer=1
echo Norm(sign_placelist(3))
sign place 3 line=5 name=c file=f.zzz
call sign_define(5)
echo Norm(sign_unplace('', {'buffer': 1, 'id': 2}))
call S()
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
call S()
sign place name=a
sign unplace * group=g1 buffer=1
sign define c priority=20
sign place line=2 name=a
sign undefine nosuch
call S()
echo Norm(sign_jump(1, 'grp', 1))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
echo Norm(sign_unplace('', {'id': 0}))
call S()
echo Norm(sign_jump(1, '', 1))
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign undefine
call S()
sign define a text=X\ 
echo Norm(sign_unplace('', {'buffer': 99}))
call S()
sign place line=2 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump 99 buffer=1
sign place 2 line=7 name=a buffer=1
sign define z text=
sign place 11 line=2 name=nosuch buffer=1
call S()
echo Norm(sign_place(0, '', 'a', 99, {'lnum': 1}))
call S()
sign place 2 line=7 name=a buffer=1
call S()
sign jump 99 buffer=1
sign jump 1 buffer=1
call sign_define('fd', 'notdict')
echo Norm(sign_place(3, '', 'a', 1))
echo Norm(sign_undefine(5))
sign place 1 line=5 name=b buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
echo Norm(sign_place(0, '', 'a', 1, 'x'))
sign jump 2 group=g2 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace('x', 5))
call S()
sign define c text=>> priority=5
call S()
sign place 2 line=2 name=b buffer=1
call S()
echo Norm(sign_undefine('nosuch'))
call S()
sign place 2 line=7 name=a buffer=1
sign place group=*
sign define h text=Z linehl=Cursor
call S()
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
sign define a text=\ X
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define c text=>> priority=5
sign define b text=中
sign list
sign define g texthl=
sign place 5 line=99 name=a buffer=1
echo NormP(sign_getplaced('', {'lnum': 3}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign place 2 line=2 name=b buffer=1
call S()
sign place
call S()
sign define a text=X
sign define a text=ABC
sign place 20 line=11 name=a buffer=1
sign place 1 line=2 name=a file=f.zzz
sign place 3 name=b buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign jump
sign place 1 line=2 name=a file=f.zzz
sign place 1 line=5 name=b buffer=1
echo Norm(sign_undefine())
call S()
sign define a text=XY
echo Norm(sign_unplace('*'))
call S()
sign place buffer=9
call S()
sign place 11 line=2 name=nosuch buffer=1
sign unplace *
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_jump(2, 'g2', 'f.zzz'))
call S()
sign place 017 line=3 name=a buffer=1
sign place 2 line=7 name=a buffer=1
echo Norm(sign_unplace(5))
call S()
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo NormP(sign_getplaced(1, {'lnum': 0}))
call S()
sign place 20 line=11 name=a buffer=1
call S()
sign unplace * buffer=1
call S()
sign place 3 line=5 name=c file=f.zzz
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define a text=ABC
echo Norm(sign_place(-1, '', 'a', 1, {'lnum': 2}))
call S()
echo Norm(sign_unplace('g1', {'id': 4}))
call S()
sign define g texthl=
echo Norm(sign_place(0, '*', 'a', 1, {'lnum': 2}))
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
call S()
sign define a text=ABC
sign unplace 2 file=f.zzz
sign jump
sign place 10 name=a
sign define c text=>> priority=5
sign define h text=Z linehl=Cursor
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 5 line=99 name=a buffer=1
sign define a text=
sign place 6 line=1 name=a priority=50 buffer=1
sign place 4 line=1 name=c group=g1 buffer=1
sign place 3 name=a file=f.zzz
sign define c linehl=Bar numhl=Baz culhl=Qux
sign place line=1
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
echo Norm(sign_getdefined('a'))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_unplace(''))
sign define d icon=x.png text=!
sign place 5 line=99 name=a buffer=1
sign unplace 4 group=* buffer=1
call S()
call sign_define('fd', 'notdict')
call S()
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
call S()
sign place 3 name=a file=f.zzz
call S()
sign jump 1 group=g1
sign place line=1
call S()
sign place 16 line=1 name=a group= buffer=1
sign undefine b
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 6 line=1 name=a priority=50 buffer=1
sign unplace 5 buffer=1 x
sign place 3 name=b buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place group= buffer=1
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
sign unplace 3 group=g1 buffer=1
sign place 3 line=5 name=c file=f.zzz
call S()
echo Norm(sign_jump(0, '', 1))
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
sign define e text=\t
echo Norm(sign_unplacelist(1))
sign place 4 line=3 name=a group=g1 file=f.zzz
sign place 13 line=2 name=a buffer=77
sign place 2 line=7 name=a buffer=1
echo Norm(sign_place(3, '', 'a', 1))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define c priority=0
normal! 5G
sign place 3 line=5 name=c file=f.zzz
call S()
sign place line=2 name=a
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace 1 buffer=1
call S()
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
call S()
echo Norm(sign_unplace('grp'))
call S()
sign place file=f.zzz
call S()
sign place line=2 name=a
echo Norm(sign_unplace('*', {'buffer': 1}))
call S()
sign place 6 line=1 name=a priority=50 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 2 line=2 name=b buffer=1
sign place 2 line=7 name=a buffer=1
sign define a text=\ X
sign place line=2 name=a
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define 0 text=0
echo Norm(sign_unplacelist([{'id': 1, 'buffer': 1}, {'group': '*'}, 4]))
sign place 2 line=7 name=a buffer=1
sign place 0 line=1 name=a buffer=1
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
sign jump 1 name=a buffer=1
echo NormP(sign_getplaced(1, 5))
call S()
sign place 1 line=2 name=a file=f.zzz
echo Norm(sign_place(3, '', 'a', 1))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 21 line=1 name=c buffer=2
call sign_define('', {})
call S()
echo Norm(sign_jump(0, '', 1))
sign define c linehl=Bar numhl=Baz culhl=Qux
call S()
sign place 9 line=2 name=a
sign define h text=Z linehl=Cursor
sign unplace group=* buffer=1
sign define g texthl=
sign define 007 text=7
call S()
sign define b text=中
call S()
sign undefine nosuch
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace *
sign define a text=X
echo Norm(sign_place(0, '', 'nosuch', 1, {'lnum': 2}))
sign place 3 line=5 name=c file=f.zzz
echo Norm(sign_place(3, '', 'a', 1))
sign define z text=
sign place 11 line=2 name=nosuch buffer=1
sign define f bad=1
call S()
sign place 15 line=1 name=a group=* buffer=1
call S()
sign place 8 line=2 name=a group=g1 priority=10 file=g.zzz
sign define e text=\t
sign define c priority=20
sign place 4 line=1 name=c group=g1 buffer=1
call S()
sign place 20 line=11 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign define a text=
sign define a text=
sign place group=g1 buffer=1
echo Norm(sign_unplace('x', 5))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place line=2 name=a
sign define a text=\ X
call S()
sign place 6 line=1 name=a priority=50 buffer=1
call S()
sign unplace 1 line=2
echo Norm(sign_unplace(5))
call S()
sign place 7 line=1 name=b priority=3 buffer=1
call S()
echo Norm(sign_unplace('grp'))
call sign_define('fa', {'text': 'F', 'texthl': 'T', 'priority': 4})
sign define e text=\\
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_jump(1, 'grp', 1))
echo NormP(sign_getplaced(1, {'lnum': 2, 'id': 1}))
sign unplace 9 name=a
sign place 9 line=2 name=a
sign place line=2 name=a
echo NormP(sign_getplaced(1, 5))
sign place name=a
sign place line=2 name=a
sign place 6 line=1 name=a priority=50 buffer=1
sign place 9 line=2 name=a
sign place 12 line=0 name=a buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 3 name=a file=f.zzz
sign unplace * group=* buffer=1
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign unplace 1 buffer=1
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(5, 'grp', 'a', 1, {'lnum': 4, 'priority': 77}))
sign define c priority=20
call S()
echo Norm(sign_unplace('', {'id': 0}))
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
echo Norm(sign_place(3, '', 'a', 1))
call S()
sign place 7 line=1 name=b priority=3 buffer=1
call S()
echo NormP(sign_getplaced(1, {'lnum': 2}))
call S()
echo Norm(sign_unplace(''))
call sign_define([{'name': 'fb', 'text': 'G'}, {'name': 'fc', 'linehl': 'L'}, {'text': 'x'}, 'str'])
call S()
echo NormP(sign_getplaced(1, 5))
call S()
echo Norm(sign_unplace('', {'id': 0}))
sign jump 1 file=f.zzz
echo Norm(sign_unplace('', {'id': 3, 'buffer': 'f.zzz'}))
call S()
echo Norm(sign_place(0, '', 'a', 1, {'lnum': 3}))
sign define c text=>> priority=5
echo NormP(sign_getplaced(1, {'id': 3}))
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
sign place 7 line=1 name=b priority=3 buffer=1
call S()
call S()
"---
call writefile(map(range(1, 12), '"line " . v:val'), 'f.zzz')
call writefile(map(range(1, 4), '"other " . v:val'), 'g.zzz')
edit f.zzz
badd g.zzz
function! SD() abort
  echo 'D' string(map(sign_getdefined(), 'sort(items(v:val))'))
endfunction
function! SP() abort
  echo 'P' string(map(sign_getplaced(), {_, v -> [v.bufnr, map(v.signs, {_, s -> sort(items(s))})]}))
  echo 'B' string(map(getbufinfo(), {_, b -> has_key(b, 'signs') ? map(copy(b.signs), 'sort(items(v:val))') : 0}))
endfunction
function! Norm(x) abort
  if type(a:x) == v:t_dict
    return sort(items(a:x))
  elseif type(a:x) == v:t_list
    return map(copy(a:x), 'type(v:val) == 4 ? sort(items(v:val)) : v:val')
  endif
  return a:x
endfunction
function! NormP(x) abort
  return map(copy(a:x), {_, d -> [d.bufnr, map(copy(d.signs), 'sort(items(v:val))')]})
endfunction
function! S() abort
  call SD()
  call SP()
endfunction
sign define a text=A
sign define b text=B texthl=Foo
sign place 1 line=5 name=b buffer=1
sign unplace * group=g1 buffer=1
sign define c priority=0
sign place 1 line=2 name=a file=f.zzz
call S()
echo Norm(sign_undefine(['fb', 'nosuch', 3]))
call S()
sign place 5 line=99 name=a buffer=1
echo Norm(sign_placelist([{'id': 0, 'group': 'p', 'name': 'a', 'buffer': 1, 'lnum': 2}, {'name': 'b'}, 3, {'id': 2, 'name': 'a', 'buffer': 'f.zzz', 'lnum': 6, 'priority': 8}]))
call S()
call S()
