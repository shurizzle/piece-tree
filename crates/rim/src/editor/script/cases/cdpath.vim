call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! call chdir('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a/b
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/c/x\\,y,@/c,**', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=zzz,zzz
let v:errmsg = ''
silent! call chdir('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/**,./c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('**,@/a,a/**;@', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c/d\ e,
let v:errmsg = ''
silent! call chdir('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('a,c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/c,@/a/b', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('@/**,a/*', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! call chdir('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('c/d e', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a,zzz,./a
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('zzz,./c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('c/d e', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=a/b
let v:errmsg = ''
silent! call chdir('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('zzz,,./c', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=
let v:errmsg = ''
silent! call chdir('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('./a,a/b,a/*', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('a/b,@/**', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('./c,a/b,c/d e', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('zzz,@/a/b,@/c/x\\,y', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let v:errmsg = ''
silent! call chdir('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c,c,a/*
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=**,./c
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! call chdir('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('zzz,a,a/*', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('c,c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a/b
let v:errmsg = ''
silent! call chdir('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=./a
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('./a,@/a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('./c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c/d\ e
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute(',a/**;@,', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('@/**,@/**', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('c/d e,@/c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=**,./c
let v:errmsg = ''
silent! call chdir('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('./c,./a,@/a/b', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c,./a
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/**,./c,a/*', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=c/d\ e
let v:errmsg = ''
silent! call chdir('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('@/a,./c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('./c,**,@/c/x\\,y', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=zzz,a/b
let v:errmsg = ''
silent! call chdir('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=./a,c
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute(',a/b', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('a/b,@/**,@/**', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c/d\ e
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=**
let v:errmsg = ''
silent! call chdir('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=./c,c
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=./a,c/d\ e
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('c', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('@/a/b,c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('**,@/c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/a/b', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/a/b', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('**,zzz,@/**', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! call chdir('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('a', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('a/b', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/c', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=a/*
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('@/**', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('@/a/b,./a,c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=a
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=./a
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('**', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('c,@/a/b,c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a,a,c
let v:errmsg = ''
silent! call chdir('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute(',@/a/b,c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('a/*,./a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('@/a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c/d\ e
let v:errmsg = ''
silent! call chdir('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('./c,@/a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('a/*,a/**;@', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/c,a/*', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=,**
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('a/**;@', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('a/**;@,@/a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('a,**,c/d e', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=zzz
let v:errmsg = ''
silent! call chdir('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=./a,./c
let v:errmsg = ''
silent! call chdir('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=,c
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/c/x\\,y,a/*', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=zzz
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('a/**;@,c,c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a,a/b
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('@/**,a/b,@/c/x\\,y', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('a,c/d e', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('a/**;@', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/c/x\\,y,@/a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=./a,a,a/*
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/c/x\\,y,a/*,a/b', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('a/**;@,a/*', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute(',a/b,a/*', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a/b
let v:errmsg = ''
silent! call chdir('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=zzz
let v:errmsg = ''
silent! call chdir('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('@/c/x\\,y,./a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute(',zzz', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c/d\ e,a/b
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a,a/b
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=**
let v:errmsg = ''
silent! call chdir('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=**,zzz
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! call chdir('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('a/*,a/b,', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('a/b', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/c/x\\,y,@/a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('./a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/**,zzz,./a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=a
let v:errmsg = ''
silent! call chdir('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('c/d e,a/b,a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=c/d\ e
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c/d\ e
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=
let v:errmsg = ''
silent! call chdir('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('a/*,./a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=./a
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/a,c,c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! call chdir('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=./c,./a
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('@/**', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let v:errmsg = ''
silent! call chdir('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a
let v:errmsg = ''
silent! call chdir('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/**,@/a/b,@/c/x\\,y', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let v:errmsg = ''
silent! call chdir('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=./a
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('c,@/**,zzz', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=a/*,./a
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! call chdir('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=c
let v:errmsg = ''
silent! call chdir('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=zzz,c,c
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/c,@/a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=**,a,
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('./c,@/a,@/c', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=c/d\ e
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=c
let v:errmsg = ''
silent! call chdir('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=zzz
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('a/**;@,@/c/x\\,y', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a/*,a/*,c
let v:errmsg = ''
silent! call chdir('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c/d\ e,./c
let v:errmsg = ''
silent! call chdir('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/a/b,zzz', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/c,c/d e', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a,a/b,**
let v:errmsg = ''
silent! call chdir('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/**,', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('**', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=zzz
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! call chdir('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('c,@/c/x\\,y', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=**
let v:errmsg = ''
silent! call chdir('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('./a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=,
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/c,./c', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let v:errmsg = ''
silent! call chdir('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('./c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=zzz
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('**,**', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('a/*,./c,a/b', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('**,a/**;@', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('zzz', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('./a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('c,a/**;@', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('c,./c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('**,**', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('@/a,a', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! call chdir('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('@/c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c/d\ e,./c
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('./a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('c', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('a,a,**', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('a/*,c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=,./c
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('zzz,@/c/x\\,y', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! call chdir('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('zzz,@/a/b,./c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=a/*,./c
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=./c,**,a
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c,c/d\ e
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('a/b,a/*,@/a/b', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('@/c,a/**;@', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=zzz
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c/d\ e,c/d\ e,**
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('./a,c/d e,@/**', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=zzz
let v:errmsg = ''
silent! call chdir('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let v:errmsg = ''
silent! call chdir('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=
let v:errmsg = ''
silent! call chdir('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=./a,**
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a/b
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/**,', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('./c,a/b', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=a/*
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a/*
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/a,zzz,@/c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=c
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/**', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('./a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('./a,', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a,c,./a
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=,c/d\ e
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=c
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('@/c/x\\,y,@/a/b,./a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('c', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('c/d e,a/b,a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a/*
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('a,**', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('x,y')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('a/**;@,@/c,@/**', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('a/b,a/b', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('@/c,c,zzz', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a,
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=c/d\ e,a
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let &cdpath = substitute('zzz,./a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=**,./a
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a/b,a/b,a/*
let v:errmsg = ''
silent! call chdir('' .. g:root .. '/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('a,@/a', '@', g:root, 'g')
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('../c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=./c
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('d')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('$MYDIR')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'tcd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=./c
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let &cdpath = substitute('a/*,@/a,@/c', '@', g:root, 'g')
let v:errmsg = ''
silent! call chdir('$NOPE/a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('a/b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('./b')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
edit c/f.txt
set cdpath=zzz
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('-')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
set cdpath=a,c/d\ e
let v:errmsg = ''
silent! execute 'lcd ' .. fnameescape('a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
"---
call mkdir('a/b/x', 'p')
call mkdir('c/d', 'p')
call mkdir('c/d e', 'p')
call mkdir('c/x,y/b', 'p')
let g:root = getcwd()
let $MYDIR = 'c'
let v:errmsg = ''
silent! execute 'chdir ' .. fnameescape('d e')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! call chdir('c')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
let v:errmsg = ''
silent! execute 'cd ' .. fnameescape('nope')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') string(v:errmsg)
