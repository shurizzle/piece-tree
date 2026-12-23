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
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
bcd a
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
autocmd DirChangedPre * echo 'pre' expand('<amatch>') S(v:event.directory) v:event.scope v:event.changed_window
autocmd DirChanged * echo 'post' expand('<amatch>') S(v:event.cwd) v:event.scope v:event.changed_window
bcd a
call W()
enew
call W()
bfirst
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
autocmd DirChangedPre * echo 'pre' expand('<amatch>') S(v:event.directory) v:event.scope v:event.changed_window
autocmd DirChanged * echo 'post' expand('<amatch>') S(v:event.cwd) v:event.scope v:event.changed_window
bcd a
exe 'lcd' g:root .. '/c'
call W()
bcd!
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
autocmd DirChangedPre * echo 'pre' expand('<amatch>') S(v:event.directory) v:event.scope v:event.changed_window
autocmd DirChanged * echo 'post' expand('<amatch>') S(v:event.cwd) v:event.scope v:event.changed_window
lcd a
lcd!
call W()
tcd a
tcd!
call W()
lcd!
bcd!
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
autocmd DirChangedPre * echo 'pre' expand('<amatch>') S(v:event.directory) v:event.scope v:event.changed_window
autocmd DirChanged * echo 'post' expand('<amatch>') S(v:event.cwd) v:event.scope v:event.changed_window
tcd a
exe 'lcd' g:root .. '/c'
lcd!
call W()
cd b
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
bcd -
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
bcd a
exe 'bcd' g:root .. '/c'
bcd -
call W()
bchdir -
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
bcd a
split
call W()
wincmd w
call W()
new
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
autocmd DirChangedPre * echo 'pre' expand('<amatch>') S(v:event.directory) v:event.scope v:event.changed_window
autocmd DirChanged * echo 'post' expand('<amatch>') S(v:event.cwd) v:event.scope v:event.changed_window
echo S(chdir('c', 'buffer'))
call W()
echo S(chdir(g:root .. '/a'))
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
autocmd DirChangedPre * echo 'pre' expand('<amatch>') S(v:event.directory) v:event.scope v:event.changed_window
autocmd DirChanged * echo 'post' expand('<amatch>') S(v:event.cwd) v:event.scope v:event.changed_window
bcd a
echo S(chdir(g:root .. '/c', 'global'))
call W()
enew
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
bcd a
echo S(execute('verbose pwd'))
exe 'lcd' g:root .. '/c'
echo S(execute('verbose pwd'))
bcd!
echo S(execute('verbose pwd'))
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
echo getcwd(0, 0, 0)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
echo getcwd(-1, 0, 0)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
echo getcwd(-1, -1, 999)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
echo haslocaldir(-1, -1, 999)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
echo getcwd(-1, -1, 'x')
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
echo haslocaldir(0, -1, 0)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
echo S(chdir('a', 'nosuch'))
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
bcd a
let b1 = bufnr()
enew
echo S(getcwd(-1, -1, b1)) haslocaldir(-1, -1, b1) haslocaldir(-1, -1, 0) S(getcwd(-1, -1, 0))
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
edit x
bcd a
enew
bdelete x
buffer x
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
edit x
bcd a
enew
bwipe x
edit x
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
edit x.txt
bcd a
mksession! s.vim
echo filter(readfile('s.vim'), 'v:val =~ "bcd" || v:val =~ "^cd" || v:val =~ "^badd" || v:val =~ "^edit" || v:val =~ "^tcd" || v:val =~ "^lcd"')->map({_, v -> S(v)})
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
edit x.txt
split y.txt
bcd a
exe 'lcd' g:root .. '/c'
mksession! s.vim
echo filter(readfile('s.vim'), 'v:val =~ "bcd" || v:val =~ "^cd" || v:val =~ "^badd" || v:val =~ "^edit" || v:val =~ "^tcd" || v:val =~ "^lcd"')->map({_, v -> S(v)})
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
edit x.txt
bcd a
enew
mksession! s.vim
echo filter(readfile('s.vim'), 'v:val =~ "bcd" || v:val =~ "^cd" || v:val =~ "^badd" || v:val =~ "^edit"')->map({_, v -> S(v)})
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
edit x.txt
bcd a
mkview! v.vim
echo filter(readfile('v.vim'), 'v:val =~ "bcd" || v:val =~ "^lcd" || v:val =~ "^cd"')
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
edit x
bcd a
split
enew
echo S(win_execute(win_getid(2), 'echo getcwd()')) S(getcwd())
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
edit x
bcd a
enew
echo S(win_execute(win_getid(1), 'echo getcwd()')) S(getcwd())
edit y
echo S(getcwd())
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
edit x
bcd a
enew
bufdo echo S(getcwd())
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
edit x
bcd a
enew
autocmd User * echo S(getcwd()) expand('<abuf>')
doautoall User
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
edit x
bcd a
enew
autocmd BufWritePre * echo S(getcwd()) expand('<afile>')
call setbufline('x', 1, 'y')
write! z
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
autocmd DirChangedPre * echo 'pre' expand('<amatch>') S(v:event.directory) v:event.scope v:event.changed_window
autocmd DirChanged * echo 'post' expand('<amatch>') S(v:event.cwd) v:event.scope v:event.changed_window
bcd a
tabnew
call W()
tabprev
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
autocmd DirChangedPre * echo 'pre' expand('<amatch>') S(v:event.directory) v:event.scope v:event.changed_window
autocmd DirChanged * echo 'post' expand('<amatch>') S(v:event.cwd) v:event.scope v:event.changed_window
lcd a
exe 'bcd' g:root .. '/c'
call W()
enew
call W()
bfirst
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
autocmd DirChangedPre * echo 'pre' expand('<amatch>') S(v:event.directory) v:event.scope v:event.changed_window
autocmd DirChanged * echo 'post' expand('<amatch>') S(v:event.cwd) v:event.scope v:event.changed_window
edit x
bcd a
edit y
call W()
edit #
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
bcd a
exe 'bcd' g:root .. '/c'
echo S(chdir('-', 'buffer'))
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
autocmd DirChangedPre * echo 'pre' expand('<amatch>') S(v:event.directory) v:event.scope v:event.changed_window
autocmd DirChanged * echo 'post' expand('<amatch>') S(v:event.cwd) v:event.scope v:event.changed_window
bcd a
exe 'cd' g:root .. '/c'
call W()
enew
call W()
bfirst
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
bcd a
echo S(expand('%:p')) S(bufname())
edit z
echo S(expand('%:p')) bufname()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
edit x
bcd a
echo S(bufname()) S(expand('%:p'))
enew
echo bufname(1)
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
bcd a
exe 'bcd!' g:root .. '/c'
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
bchdir a
call W()
bchdir!
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
bcd nosuch
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
edit x
bcd a
enew
call W()
wincmd v
buffer x
call W()
wincmd w
call W()
"---
call mkdir('a/b c%', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
edit x
call chdir('a/b c%', 'buffer')
edit y
mksession! s.vim
%bwipe!
echo S(getcwd()) haslocaldir(-1, -1, 0)
source s.vim
echo S(getcwd()) fnamemodify(bufname(), ':t') haslocaldir(-1, -1, 0)
buffer x
echo S(getcwd()) fnamemodify(bufname(), ':t') haslocaldir(-1, -1, 0)
buffer y
echo S(getcwd()) fnamemodify(bufname(), ':t') haslocaldir(-1, -1, 0)
buffer x
echo S(getcwd()) fnamemodify(bufname(), ':t') exists('#BufEnter#<buffer>')
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
set hidden
edit x
bcd a
enew
autocmd User X if bufnr() == 1 | echo S(getcwd()) | exe 'cd' g:root .. '/c' | echo S(getcwd()) | exe 'cd' g:root .. '/a' | echo S(getcwd()) | endif
doautoall User X
call W()
buffer x
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
set hidden
edit x
bcd a
split
enew
autocmd User X if bufnr() == 1 | echo S(getcwd()) | exe 'tcd' g:root .. '/c' | echo S(getcwd()) | endif
doautoall User X
call W()
wincmd w
call W()
"---
call mkdir('a/b', 'p')
call mkdir('c', 'p')
let g:root = getcwd()
func S(d)
  return fnamemodify(a:d, ':s?' .. g:root .. '?R?')
endfunc
func W()
  echo S(getcwd()) S(getcwd(0)) S(getcwd(-1)) S(getcwd(-1, -1)) S(getcwd(-1, -1, 0)) S(getcwd(-1, -1, -1)) haslocaldir() haslocaldir(-1) haslocaldir(-1, -1, 0)
endfunc
set hidden
edit x
bcd a
enew
autocmd User X if bufnr() == 1 | echo S(getcwd()) | bcd b | echo S(getcwd()) | endif
doautoall User X
call W()
buffer x
call W()
