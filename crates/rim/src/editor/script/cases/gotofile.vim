call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
3
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
3
normal gF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
4
normal gF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
5
normal gF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
5
normal! 0gF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
15
normal! $gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
15
normal! 0gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
12
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
11
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
7
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
7
set path=sub,other
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
7
set path=sub,other
normal 2gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
7
set path=sub,other
normal 3gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
8
set path=sub/**
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
10
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
10
set sua=.x
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
13
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
13
echo expand('<cfile>')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
9
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
9
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
normal [f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
normal ]f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
call setline(1, 'changed')
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
call setline(1, 'changed')
set hidden
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
split
call setline(1, 'changed')
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
set wfb
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
normal gf
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
normal gf
exe "normal \<C-O>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
14
set inex=substitute(v:fname,'^x','sub/','')
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
set inex=execute('let\ g:seen\ =\ v:fname')[-1:]
normal gf
echo g:seen v:fname
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
14
set inex=nosuch
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
14
set inex=[v:fname]
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
14
set inex=1.5
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
14
set inex=setline(1,'x')
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
14
set inex=v:fname[1:]
set path=sub
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
setlocal inex=v:fname[1:]
echo &inex &l:inex &g:inex
e b.x
echo &inex
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
normal! 0v2lgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
4
normal! 0v2lgF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
4
normal! 0v2lgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
normal! 0vjgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
normal! Vgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
15
normal! $v2hgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
15
set selection=exclusive
normal! 0v3lgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
14
set path=sub
normal! 0lv2lgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
exe "normal! 0v2l\<C-W>f"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
normal! 0v2l]f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
wincmd f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
exe "normal \<C-W>f"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
exe "normal \<C-W>\<C-F>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
4
wincmd F
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
11
wincmd f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
7
set path=sub,other
exe "normal 2\<C-W>f"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
split b.x
wincmd w
wincmd f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
split b.x
wincmd w
set swb=useopen
wincmd f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
4
split b.x
wincmd w
set swb=usetab
wincmd F
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
set wfb
wincmd f
echo &wfb
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
call setline(1, 'changed')
wincmd f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
set swb=useopen
wincmd f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
set swb=useopen
call setline(1, 'changed')
wincmd f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
split b.x
wincmd w
sbuffer b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
split b.x
wincmd w
set swb=useopen
sbuffer b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
split b.x
set swb=useopen
sbuffer b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
badd b.x
set swb=useopen
sbuffer b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
split b.x
wincmd w
set swb=useopen,split
sbnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set swb=nosuch
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set swb=useopen,vsplit,uselast
echo &swb
set swb+=newtab
echo &swb
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
find b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
find nosuch.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
find
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
find s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other
find s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other
2find s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other
3find s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other
find 2 s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub/**
find d.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub/**
find d
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub/**
set sua=.x
find d
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
find +3 b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
find ++ff=unix b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
find b.x | echo 'after'
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
call setline(1, 'changed')
find b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
call setline(1, 'changed')
find! b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
set wfb
find b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
set wfb
find! b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
set wfb
sfind b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
sfind b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
5sfind b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other
2sfind s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
sfind nosuch.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
sfind +2 b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
find ./s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
find ../b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
fin b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
sf b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
find a.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
func FF(arg, cmdcomplete)
  echo 'FF' a:arg a:cmdcomplete
  return ['b.x', 'a.x']
endfunc
set ffu=FF
find x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
func FF(arg, cmdcomplete)
  return ['b.x', 'a.x']
endfunc
set ffu=FF
2find x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
func FF(arg, cmdcomplete)
  return ['b.x', 'a.x']
endfunc
set ffu=FF
3find x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
func FF(arg, cmdcomplete)
  return []
endfunc
set ffu=FF
find x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
func FF(arg, cmdcomplete)
  return 'b.x'
endfunc
set ffu=FF
find x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
func FF(arg, cmdcomplete)
  return [1, 'b.x']
endfunc
set ffu=FF
find x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
func FF(arg, cmdcomplete)
  throw 'oops'
endfunc
set ffu=FF
find x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set ffu=nosuch
find x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set ffu={a,c->[a]}
find b.x
echo &ffu
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set ffu={a,c->[a]}
sfind b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
func FF(arg, cmdcomplete)
  return ['a.x']
endfunc
setlocal ffu=FF
echo &ffu &l:ffu &g:ffu
find b.x
setlocal ffu=
find b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
func FF(arg, cmdcomplete)
  return ['a.x']
endfunc
setglobal ffu=FF
echo &ffu &l:ffu &g:ffu
find b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
func FF(arg, cmdcomplete)
  call setline(1, 'x')
  return ['b.x']
endfunc
set ffu=FF
find x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
func FF(arg, cmdcomplete)
  return ['b.x']
endfunc
set ffu=function('FF')
find x
echo &ffu
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
sandbox set ffu=x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
call writefile(['vim: set fde=1 sw=3:'], 'm.x')
e m.x
echo &fde &sw
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
call writefile(['vim: set sw=3 fde=1:'], 'm.x')
e m.x
echo &fde &sw
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
call writefile(['vim: set ffu=FF:'], 'm.x')
e m.x
echo &ffu
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
call writefile(['vim: set inex=1:'], 'm.x')
e m.x
echo &inex
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
call writefile(['vim: set stl=x:'], 'm.x')
e m.x
echo &l:stl
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
call writefile(['vim: set cpt=.:'], 'm.x')
e m.x
echo &cpt
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
call writefile(['vim: set mle:'], 'm.x')
e m.x
echo &mle
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set mle
call writefile(['vim: set fde=1 inex=2:'], 'm.x')
e m.x
echo &fde &inex
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set mle
call writefile(['vim: set inex=writefile([],\'w.x\'):', 'b.x'], 'm.x')
e m.x
2
normal gf
echo filereadable('w.x')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set mle
call writefile(['vim: set inex=writefile([],\'w.x\'):', 'b.x'], 'm.x')
e m.x
2
setlocal inex=writefile([],'w.x')
normal gf
echo filereadable('w.x')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set inex=writefile([],'w.x')
e a.x
14
sandbox normal gf
echo filereadable('w.x')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set mle?
set nomle
echo &mle
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
echo filter(getcompletion('find ', 'cmdline'), {_, v -> v !~# '^\(case\.vim\|out\.txt\)$'})
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=,,
echo filter(getcompletion('find ', 'cmdline'), {_, v -> v !~# '^\(case\.vim\|out\.txt\)$'})
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other
echo getcompletion('find s', 'cmdline')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other
echo getcompletion('find ', 'cmdline')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub/**
echo getcompletion('find ', 'cmdline')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub/**,other
echo getcompletion('find **/', 'cmdline')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub/**,other
echo getcompletion('find **/s', 'cmdline')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub/**
echo getcompletion('find d', 'cmdline')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=.,,sub
e sub/s.x
echo filter(getcompletion('find ', 'cmdline'), {_, v -> v !~# '^\(case\.vim\|out\.txt\)$'})
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=.,,sub
e sub/deep/d.x
echo filter(getcompletion('find ', 'cmdline'), {_, v -> v !~# '^\(case\.vim\|out\.txt\)$'})
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other
echo getcompletion('s', 'file_in_path')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other
echo getcompletion('S', 'file_in_path')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other
echo getcompletion('deep/', 'file_in_path')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other
echo getcompletion('./s', 'file_in_path')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other
echo getcompletion('/nosuch', 'file_in_path')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other
set wildignore=*.y
echo getcompletion('', 'file_in_path')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other
set suffixes=.x
echo getcompletion('', 'file_in_path')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other
set suffixes=.x
echo getcompletion('', 'file_in_path', 1)
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other
set wildignore=*.y
echo getcompletion('', 'file_in_path', 1)
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other
echo getcompletion('find! s', 'cmdline') getcompletion('sfind s', 'cmdline') getcompletion('2find s', 'cmdline')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,other,
echo getcompletion('find s', 'cmdline')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set path=sub,sub/deep
echo getcompletion('find ', 'cmdline')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set cdpath=sub,other
echo getcompletion('', 'dir_in_path') getcompletion('d', 'dir_in_path') getcompletion('cd ', 'cmdline')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set cdpath=,,sub
echo getcompletion('', 'dir_in_path')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
func FF(a, c)
  echo a:a a:c
  return ['zz', 1, 'yy']
endfunc
set ffu=FF
echo getcompletion('find x', 'cmdline') getcompletiontype('find x') getcompletiontype('sfind x') getcompletion('x', 'file_in_path')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
func FF(a, c)
  return 'x'
endfunc
set ffu=FF
echo getcompletion('find x', 'cmdline')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set ffu={a,c->[a.'1',a.'2']}
echo getcompletion('find a\ b', 'cmdline') getcompletion('find a b', 'cmdline')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set ffu={a,c->[a]}
command -complete=file_in_path -nargs=1 F echo
echo getcompletiontype('F x') getcompletion('F b', 'cmdline')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
set ffu={a,c->[a]}
echo getcompletion('find $HOM', 'cmdline')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
10
normal ]f
sbuffer b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
sfind b.x
2sfind b
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
2
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
11
normal gf
2sfind b
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
4
split
call setline(1, 'changed')
normal gf
wincmd F
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
12
split b.x
normal! 3wgf
normal! Vgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
7
call setline(1, 'changed')
find! d.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
9
set selection=exclusive
set wfb
normal 2gf
wincmd F
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
8
call setline(1, 'changed')
normal! Vgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
3
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
9
set swb=useopen
2sfind b.x
find! d.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
13
split
set sua=.x
sbuffer b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
7
set path=sub/**
1find ./s.x
3sfind b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
11
normal 3gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
14
set selection=exclusive
1sfind nosuch.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
5
2find s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
3
set inex=v:fname[1:]
normal! $v3hgF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
12
call setline(1, 'changed')
normal ]f
find! o.y
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
5
normal! 1wgf
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
3
3sfind o.y
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
14
normal! 0v3lgf
find! ./s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
11
wincmd f
normal! Vgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
15
split b.x
sfind nosuch.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
1
set swb=useopen
1sfind b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
4
sfind b
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
2
set sua=.x
set path=sub,other
normal gf
normal! Vgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
14
set selection=exclusive
find b
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
11
3find sub/s.x
normal! 0v1lgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
3
exe "normal 2\<C-W>f"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
9
set path=sub/**
find nosuch.x
normal! 0v3lgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
10
set selection=exclusive
normal gF
find! d.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
2
set swb=useopen
set sua=.x
normal! 0v3lgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
6
set swb=useopen
2sfind s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
14
normal 2gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
4
wincmd F
wincmd F
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
12
find! nosuch.x
normal! $v3hgF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
2
normal gF
normal! Vgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
7
set sua=.x
normal 2gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
5
2find d.x
exe "normal 2\<C-W>f"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
6
normal 2gf
find o.y
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
1
set hidden
normal! Vgf
normal ]f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
4
find! nosuch.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
14
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
13
call setline(1, 'changed')
wincmd f
normal 3gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
13
find s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
9
set path=sub,other
set hidden
wincmd f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
14
set selection=exclusive
set wfb
wincmd F
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
3
normal! $v1hgF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
9
set inex=v:fname[1:]
1sfind o.y
find nosuch.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
1
set sua=.x
set swb=useopen
normal gF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
3
set hidden
set selection=exclusive
normal! $v2hgF
wincmd F
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
8
normal! 2wgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
11
split
set selection=exclusive
sbuffer b.x
normal! 0v3lgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
9
split b.x
set wfb
normal! 0v1lgf
normal! 3wgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
9
normal! Vgf
1find sub/s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
2
wincmd F
sfind b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
11
split b.x
find! d.x
normal gF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
11
normal 1gf
1sfind o.y
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
7
1sfind sub/s.x
exe "normal 1\<C-W>f"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
9
normal! $v1hgF
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
1
normal! $v1hgF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
3
split
set path=sub,other
normal! $v3hgF
wincmd F
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
7
find! nosuch.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
15
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
13
set wfb
set hidden
normal! 2wgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
9
set path=sub/**
set inex=v:fname[1:]
normal gf
2sfind nosuch.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
7
set selection=exclusive
normal ]f
find! b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
11
split b.x
set selection=exclusive
3sfind o.y
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
12
split b.x
3sfind b
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
9
sfind ./s.x
normal 2gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
11
set wfb
sfind d.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
13
set selection=exclusive
wincmd F
2find o.y
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
9
set hidden
normal! $v2hgF
3sfind b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
9
normal 2gf
1sfind d.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
12
find! nosuch.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
5
normal! 0v2lgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
set inex=v:fname[1:]
set wfb
3sfind b.x
wincmd F
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
10
split
set sua=.x
wincmd F
find b
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
10
split
set wfb
find! o.y
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
13
split
wincmd F
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
15
set hidden
set swb=useopen
3sfind d.x
wincmd f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
5
split
exe "normal 3\<C-W>f"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
find s.x
wincmd F
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
1
sbuffer b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
11
normal ]f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
8
set sua=.x
normal! 0v1lgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
9
set sua=.x
split
normal! $v2hgF
normal ]f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
1
find nosuch.x
exe "normal 2\<C-W>f"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
3
find! b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
7
set hidden
3sfind nosuch.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
1
set inex=v:fname[1:]
normal gF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
2
sbuffer b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
5
split
set wfb
find! nosuch.x
normal! $v3hgF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
1
set selection=exclusive
set swb=useopen
2find b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
9
set inex=v:fname[1:]
sfind s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
5
set swb=useopen
split b.x
normal! $v1hgF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
1
normal gF
normal! 2wgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
6
normal gF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
13
call setline(1, 'changed')
normal 2gf
normal 2gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
1
set path=sub,other
set path=sub/**
normal! $v2hgF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
5
normal! 0v3lgf
find o.y
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
8
3sfind b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
12
2find ./s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
7
set hidden
normal gF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
5
set path=sub/**
find b.x
normal! 1wgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
15
set path=sub/**
set selection=exclusive
2sfind sub/s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
15
split b.x
normal 3gf
wincmd f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
14
set selection=exclusive
find ./s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
5
set swb=useopen
normal! 1wgf
wincmd f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
3
sfind b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
9
set path=sub,other
split b.x
exe "normal 2\<C-W>f"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
10
set wfb
exe "normal 3\<C-W>f"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
14
sbuffer b.x
normal! 0v1lgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
7
set wfb
exe "normal 2\<C-W>f"
normal! $v2hgF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
12
set selection=exclusive
set sua=.x
normal 2gf
normal gF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
4
split b.x
normal ]f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
11
set inex=v:fname[1:]
set path=sub,other
normal! 2wgf
2sfind d.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
8
set hidden
set inex=v:fname[1:]
normal! $v3hgF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
12
set swb=useopen
sfind nosuch.x
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
7
call setline(1, 'changed')
3find sub/s.x
find sub/s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
8
set hidden
wincmd f
normal! $v2hgF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
13
set sua=.x
normal! 2wgf
normal! $v2hgF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
4
call setline(1, 'changed')
set sua=.x
normal 1gf
exe "normal 1\<C-W>f"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
1
wincmd f
find! d.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
set swb=useopen
exe "normal 3\<C-W>f"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
1
split b.x
normal ]f
wincmd F
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
11
set sua=.x
2sfind sub/s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
2
call setline(1, 'changed')
find! b
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
9
set sua=.x
sbuffer b.x
find s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
13
set wfb
set path=sub/**
normal gF
normal! Vgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
5
split b.x
sfind d.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
4
set inex=v:fname[1:]
normal! 1wgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
5
split b.x
normal! $v2hgF
sbuffer b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
6
3sfind d.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
9
set inex=v:fname[1:]
exe "normal 2\<C-W>f"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
6
wincmd f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
set inex=v:fname[1:]
split b.x
wincmd F
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
10
sfind b.x
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
12
find o.y
normal gf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
3
wincmd f
1find s.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
2
set path=sub/**
normal! $v3hgF
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
1
find! b
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
11
set path=sub,other
normal! 2wgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
15
split b.x
set hidden
find! sub/s.x
sfind o.y
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
15
wincmd f
wincmd F
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
5
set path=sub,other
normal! 2wgf
wincmd f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
6
normal! 3wgf
normal! Vgf
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e a.x
2
set hidden
set wfb
sbuffer b.x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e b.x
3
2sfind s.x
wincmd f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
"---
call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | call writefile(['l1 ' . f] + ['b.x', 'see b.x line 3', 'b.x:2', 'b.x(3)', 'sub/s.x', 's.x', 'd.x', './s.x', 'b', 'nosuch.x', '  ', 'file:/x/b.x', 'xs.x', 'a.x b.x'], f) | endfor
e sub/s.x
11
set swb=useopen
wincmd f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) mode() &modified
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})
