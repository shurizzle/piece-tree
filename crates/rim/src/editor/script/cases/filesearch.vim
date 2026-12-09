call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('top.txt') finddir('top.txt')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt') finddir('f.txt')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('nope') finddir('nope')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('') finddir('')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('a') finddir('a')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('a/f.txt') finddir('a/f.txt')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('b/f.txt') finddir('b/f.txt')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('./top.txt') finddir('./top.txt')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('./a/f.txt') finddir('./a/f.txt')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('../x') finddir('../x')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('.') finddir('.')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('..') finddir('..')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a') findfile('f.txt', 'a', -1) finddir('c', 'a', -1) finddir('b', 'a')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/b') findfile('f.txt', 'a/b', -1) finddir('c', 'a/b', -1) finddir('b', 'a/b')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/**') findfile('f.txt', 'a/**', -1) finddir('c', 'a/**', -1) finddir('b', 'a/**')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/**1') findfile('f.txt', 'a/**1', -1) finddir('c', 'a/**1', -1) finddir('b', 'a/**1')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/**2') findfile('f.txt', 'a/**2', -1) finddir('c', 'a/**2', -1) finddir('b', 'a/**2')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/**0') findfile('f.txt', 'a/**0', -1) finddir('c', 'a/**0', -1) finddir('b', 'a/**0')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', '**') findfile('f.txt', '**', -1) finddir('c', '**', -1) finddir('b', '**')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', '**/c') findfile('f.txt', '**/c', -1) finddir('c', '**/c', -1) finddir('b', '**/c')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/*/c') findfile('f.txt', 'a/*/c', -1) finddir('c', 'a/*/c', -1) finddir('b', 'a/*/c')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/*') findfile('f.txt', 'a/*', -1) finddir('c', 'a/*', -1) finddir('b', 'a/*')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', '*') findfile('f.txt', '*', -1) finddir('c', '*', -1) finddir('b', '*')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'd,a') findfile('f.txt', 'd,a', -1) finddir('c', 'd,a', -1) finddir('b', 'd,a')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a,d') findfile('f.txt', 'a,d', -1) finddir('c', 'a,d', -1) finddir('b', 'a,d')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/b/c,a') findfile('f.txt', 'a/b/c,a', -1) finddir('c', 'a/b/c,a', -1) finddir('b', 'a/b/c,a')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', ',,') findfile('f.txt', ',,', -1) finddir('c', ',,', -1) finddir('b', ',,')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', '.') findfile('f.txt', '.', -1) finddir('c', '.', -1) finddir('b', '.')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'nope,a') findfile('f.txt', 'nope,a', -1) finddir('c', 'nope,a', -1) finddir('b', 'nope,a')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/b/') findfile('f.txt', 'a/b/', -1) finddir('c', 'a/b/', -1) finddir('b', 'a/b/')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 's p') findfile('f.txt', 's p', -1) finddir('c', 's p', -1) finddir('b', 's p')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 's\ p') findfile('f.txt', 's\ p', -1) finddir('c', 's\ p', -1) finddir('b', 's\ p')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/**x') findfile('f.txt', 'a/**x', -1) finddir('c', 'a/**x', -1) finddir('b', 'a/**x')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/**3x') findfile('f.txt', 'a/**3x', -1) finddir('c', 'a/**3x', -1) finddir('b', 'a/**3x')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', '../') findfile('f.txt', '../', -1) finddir('c', '../', -1) finddir('b', '../')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', '/nope') findfile('f.txt', '/nope', -1) finddir('c', '/nope', -1) finddir('b', '/nope')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/**', 1) finddir('c', 'a/**', 1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/**', 2) finddir('c', 'a/**', 2)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/**', 3) finddir('c', 'a/**', 3)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/**', 9) finddir('c', 'a/**', 9)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/**', 0) finddir('c', 'a/**', 0)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/**', -1) finddir('c', 'a/**', -1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/**', '2') finddir('c', 'a/**', '2')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/**', []) finddir('c', 'a/**', [])
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', '', -1)
set path=a/**
echo findfile('f.txt', '', -1) findfile('f.txt') &path
set path&
echo &path
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
cd a/b/c
echo findfile('f.txt', '.;') findfile('f.txt', '.;', -1) findfile('top.txt', '.;')
echo findfile('f.txt', getcwd() . ';', -1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
cd a/b/c
echo findfile('top.txt', ';') finddir('d', ';') finddir('a', ';', -1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
cd a/b/c
let s = fnamemodify('../..', ':p:h')
echo findfile('top.txt', '.;' . s) findfile('f.txt', '.;' . s, -1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
cd a/b/c
let s = fnamemodify('..', ':p:h')
echo findfile('top.txt', '.;' . s) findfile('f.txt', '.;' . s, -1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
cd a/b/c
echo findfile('f.txt', ';' . getcwd(), -1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', fnamemodify('a', ':p'), -1) findfile('f.txt', fnamemodify('a', ':p') . '**', -1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile(fnamemodify('top.txt', ':p')) findfile(fnamemodify('a', ':p')) finddir(fnamemodify('a', ':p'))
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo substitute(findfile('$HOME') . '|' . findfile('~') . '|' . finddir('~'), escape($HOME, '\\.'), 'HOMEDIR', 'g') findfile('a/../top.txt')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
set suffixesadd=.txt,.vim
echo findfile('f', 'a/**', -1) findfile('g', 'a/**') findfile('./top') findfile('./a/f') finddir('a', '.') &sua
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
setlocal sua=.md
echo findfile('k', 'a/**') finddir('c', 'a/**')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
edit a/b/g.vim
echo findfile('f.txt', '.') findfile('f.txt', './c') findfile('f.txt', '.,,') finddir('c', '.') findfile('f.txt', './**', -1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
edit a/x/f.txt
set path=.,,
echo findfile('f.txt') findfile('top.txt') findfile('f.txt', '', -1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('f.txt', 'a/**', -1, 1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile([]) findfile('f.txt', []) findfile('f.txt', {}, 1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
set wildignore=*/x
echo findfile('f.txt', 'a/**', -1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
set wildignore=*.txt
echo findfile('f.txt', 'a/**', -1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
setlocal path=a
echo &path &l:path &g:path findfile('f.txt')
new
echo &path '|' &l:path findfile('f.txt')
wincmd p
echo &path findfile('f.txt')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
setlocal path=a
set path=d
echo &path '|' &l:path &g:path findfile('f.txt')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
setlocal path=a
setglobal path=a/b
echo &path &l:path &g:path findfile('f.txt')
new
echo &path findfile('f.txt')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
set path=d
setlocal path<
echo &path &l:path &g:path
setlocal path=a
set path<
echo &path '|' &l:path &g:path
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
setlocal path=a
setlocal path?
setglobal path?
set path?
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
setlocal path+=d
echo &path &l:path &g:path
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
set path+=a
echo &path &l:path &g:path findfile('f.txt', '', -1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
setlocal path=a
let &path = 'd'
echo &path &l:path &g:path
let &l:path = 'a/b'
echo &path &l:path &g:path
let &g:path = 'x'
echo &path &l:path &g:path
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
call mkdir('w[1]/v', 'p') | call writefile([], 'w[1]/f.txt') | call writefile([], 'w[1]/v/f.txt')
echo findfile('f.txt', 'w[1]') findfile('f.txt', 'w[1]/**', -1) findfile('f.txt', '**', -1) finddir('v', 'w[1]')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
call mkdir('w[1]/v', 'p') | call writefile([], 'w[1]/v/f.txt') | call mkdir('w1', 'p')
echo findfile('f.txt', 'w[1]/*', -1) finddir('v', 'w*', -1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo findfile('http://x/y') findfile('http://x/y', 'a') finddir('ftp://h/d')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
set viewoptions+=options
setlocal path=a,d sua=.x
mkview v.vim
echo filter(readfile('v.vim'), 'v:val =~ "path" || v:val =~ "suffixesadd"')
set path=a
mkview! v.vim
echo filter(readfile('v.vim'), 'v:val =~ "path"')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('a', '*')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('a,d', '*.txt')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('a,d', 'f.txt')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('a/b', '**')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('.', '*/f.txt')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('', 'top.txt')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('a', 'nope')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('a,', '*')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('a/', '*')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('nope', '*')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('a', '*', 0, 1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('a', '*', 1, 1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('a,d', '*', 0, 1, 1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('a', 'b/*')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('s\,p', '*')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('a', '*', [])
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('a', [])
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath([], '*')
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
echo globpath('a', '*', 0, [])
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
set suffixes=.vim
echo globpath('a/b', '*') globpath('a/b', '*', 1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
set wildignore=*.txt
echo globpath('a/b', '*') globpath('a/b', '*', 1)
"---
call mkdir('a/b/c', 'p') | call mkdir('a/x', 'p') | call mkdir('d/e', 'p') | call mkdir('s p', 'p') | for f in ['a/f.txt', 'a/b/f.txt', 'a/b/c/f.txt', 'a/x/f.txt', 'a/b/g.vim', 'top.txt', 'a/b/c/h', 'd/e/f.txt', 'd/f.txt', 's p/f.txt', 'a/b/c/k.md'] | call writefile([], f) | endfor
set wildignorecase wildignore=*.vim
echo globpath('a/b', '*') globpath('a/b', '*.txt')
