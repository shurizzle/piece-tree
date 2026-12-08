call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
lcd a
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
tcd a
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
cd a
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
tcd a
lcd b
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
lcd a
cd c
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
lcd a
tcd c
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
tcd a
cd c
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
lcd a
split
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
wincmd w
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
lcd a
new
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
wincmd p
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
split
lcd a
wincmd w
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
wincmd w
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
split
lcd a
wincmd w
cd c
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
wincmd w
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
split
tcd a
wincmd w
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
split
lcd a
wincmd w
lcd c
wincmd w
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
wincmd w
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
split
lcd a
echo fnamemodify(getcwd(1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(2), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(1, 1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(2, 1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(1000), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(1001), ':s?' .. g:root .. '?R?') haslocaldir(1) haslocaldir(2) haslocaldir(1, 1) haslocaldir(2, 0)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo getcwd(3)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo haslocaldir(3)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo getcwd(1, 2)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo haslocaldir(1, 2)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo getcwd(1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo haslocaldir(1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo getcwd(-2)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo haslocaldir(-2)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo getcwd('x')
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo haslocaldir('x')
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo getcwd([])
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo haslocaldir([])
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo getcwd(0, 'x')
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo haslocaldir(0, 'x')
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo getcwd(-1, 2)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo haslocaldir(-1, 2)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
lcd a
lcd -
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
lcd a
lcd c
lcd -
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
tcd a
tcd -
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
lcd -
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
tcd -
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
cd a
lcd -
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
lcd a
cd -
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
cd a
cd c
cd -
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo fnamemodify(chdir('a'), ':s?' .. g:root .. '?R?')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
lcd a
echo fnamemodify(chdir('b'), ':s?' .. g:root .. '?R?')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
tcd a
echo fnamemodify(chdir('b'), ':s?' .. g:root .. '?R?')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo fnamemodify(chdir('a', 'window'), ':s?' .. g:root .. '?R?')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo fnamemodify(chdir('a', 'tabpage'), ':s?' .. g:root .. '?R?')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
lcd a
echo fnamemodify(chdir('c', 'global'), ':s?' .. g:root .. '?R?')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
lcd a
echo fnamemodify(chdir('-', 'window'), ':s?' .. g:root .. '?R?')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
echo fnamemodify(chdir('nosuch', 'window'), ':s?' .. g:root .. '?R?')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
set verbose=1
pwd
lcd a
pwd
lcd -
tcd a
pwd
cd c
pwd
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
autocmd DirChangedPre * echo 'pre' expand('<amatch>') fnamemodify(v:event.directory, ':s?' .. g:root .. '?R?') v:event.changed_window
autocmd DirChanged * echo 'post' expand('<amatch>') fnamemodify(v:event.cwd, ':s?' .. g:root .. '?R?') v:event.changed_window
lcd a
split
wincmd w
new
wincmd p
cd c
tcd b
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
autocmd DirChanged * echo 'post' expand('<amatch>') fnamemodify(v:event.cwd, ':s?' .. g:root .. '?R?') v:event.changed_window
split
lcd a
wincmd w
wincmd w
only
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
split
lcd a
echo fnamemodify(win_execute(1000, 'echo getcwd()'), ':s?' .. g:root .. '?R?')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
split
lcd a
echo fnamemodify(win_execute(1000, 'lcd ../c | echo getcwd()'), ':s?' .. g:root .. '?R?')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
wincmd w
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
split
echo win_execute(1000, 'lcd a')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
wincmd w
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
lcd a
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(expand('%:p'), ':s?' .. g:root .. '?R?')
edit x.txt
echo fnamemodify(expand('%:p'), ':s?' .. g:root .. '?R?') expand('%')
wincmd w
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
edit x.txt
split
lcd a
echo expand('%')
wincmd w
echo expand('%')
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
lcd a
close
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
split
lcd a
close
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
split
lcd a
wincmd w
close
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
lcd a
call setbufline(bufadd('other'), 1, 'x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
autocmd BufEnter other lcd c
call setbufline(bufadd('other'), 1, 'x')
echo fnamemodify(getcwd(), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(0, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, 0), ':s?' .. g:root .. '?R?') fnamemodify(getcwd(-1, -1), ':s?' .. g:root .. '?R?') haslocaldir() haslocaldir(0) haslocaldir(-1) haslocaldir(-1, 0) haslocaldir(-1, -1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
edit x.txt
lcd a
mkview! v.vim
echo filter(readfile('v.vim'), 'v:val =~ "^lcd"')->map({_, v -> fnamemodify(v, ':s?' .. g:root .. '?R?')})
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
edit x.txt
lcd a
set viewoptions=cursor
mkview! v.vim
echo filter(readfile('v.vim'), 'v:val =~ "^lcd"')
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
split
echo 'a' fnamemodify(win_execute(1000, 'echo getcwd()'), ':s?' .. g:root .. '?R?') 'b'
