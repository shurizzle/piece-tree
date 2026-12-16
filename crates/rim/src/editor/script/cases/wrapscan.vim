set report=0
call setline(1, ['  foo bar foo', 'beta alpha', 'alpha beta gamma', ''])
call cursor(4, 7)
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'beta alpha', 'x alpha y beta z', '  foo bar foo', 'alpha beta gamma', 'gamma foo  bar', '', 'last foo line'])
call cursor(1, 7)
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'bar', 'pos': [1, 1, 0]})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('bar', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2?bar\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/gamma/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'last foo line', 'gamma foo  bar', '', 'alpha beta gamma'])
call cursor(4, 7)
let v:errmsg = ''
silent! execute '/o/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['last foo line', 'x alpha y beta z', '  foo bar foo', 'bar', 'gamma foo  bar'])
call cursor(2, 9)
let v:errmsg = ''
silent! normal! 3N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'gamma foo  bar', 'last foo line', '  foo bar foo', '', 'alpha beta gamma'])
call cursor(3, 10)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y?o?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/foo/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('gamma', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'alpha beta gamma', 'last foo line', '', 'x alpha y beta z', 'bar', 'gamma foo  bar', 'beta alpha'])
call cursor(3, 6)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! 2?foo?;?o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'bar', '  foo bar foo', 'beta alpha', 'alpha beta gamma'])
call cursor(5, 4)
let v:errmsg = ''
echo search('alpha', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /foo/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('^b', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['x alpha y beta z', 'bar', 'last foo line', '', 'alpha beta gamma', 'beta alpha', '  foo bar foo', 'gamma foo  bar'])
call cursor(1, 5)
let @/ = 'foo'
let v:errmsg = ''
echo searchpos('gamma', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?alpha?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', '  foo bar foo', 'x alpha y beta z', 'gamma foo  bar', 'alpha beta gamma', 'last foo line', ''])
call cursor(2, 10)
let v:errmsg = ''
silent! execute '/^b/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('zzz', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['beta alpha', '  foo bar foo', 'bar'])
call cursor(3, 3)
let v:errmsg = ''
silent! execute "normal! y?beta?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /alpha/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'gamma foo  bar', 'last foo line', 'beta alpha', 'bar'])
call cursor(1, 5)
let @/ = 'beta'
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['last foo line', 'alpha beta gamma', 'gamma foo  bar', 'x alpha y beta z', '  foo bar foo', 'beta alpha', 'bar'])
call cursor(3, 5)
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', 'gamma foo  bar', 'x alpha y beta z', 'bar', 'last foo line'])
call cursor(1, 4)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! /foo/;/zzz\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('gamma', 'bW')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['bar', 'beta alpha', 'alpha beta gamma', '  foo bar foo', 'last foo line', 'x alpha y beta z', '', 'gamma foo  bar'])
call cursor(5, 10)
let v:errmsg = ''
silent! execute "normal! 2/beta/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2?^b?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! vlygn\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['x alpha y beta z', '  foo bar foo', 'beta alpha'])
call cursor(3, 5)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! d/alpha\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma', 'x alpha y beta z', 'last foo line', 'beta alpha', 'bar', '', 'gamma foo  bar'])
call cursor(3, 2)
let v:errmsg = ''
silent! execute "normal! /foo/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /gamma/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('bar', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'gamma foo  bar', '  foo bar foo', 'alpha beta gamma', 'x alpha y beta z'])
call cursor(1, 8)
let v:errmsg = ''
silent! execute '/^b/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'gamma foo  bar', '  foo bar foo'])
call cursor(1, 5)
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/alpha/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?^b?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'alpha beta gamma', 'last foo line', 'gamma foo  bar', 'beta alpha', 'x alpha y beta z', 'bar', '  foo bar foo'])
call cursor(5, 9)
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?gamma?;/^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! cgnX\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'alpha', 'maxcount': 2})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', 'x alpha y beta z', 'alpha beta gamma'])
call cursor(1, 3)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'bar', '', '  foo bar foo', 'x alpha y beta z', 'alpha beta gamma'])
call cursor(5, 9)
let v:errmsg = ''
let @/ = 'foo'
silent! execute "normal! vhgn\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'gamma foo  bar', 'alpha beta gamma', 'x alpha y beta z'])
call cursor(2, 5)
let @/ = 'beta'
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['x alpha y beta z', '', 'last foo line', 'alpha beta gamma'])
call cursor(4, 4)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! ?alpha?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'last foo line', 'gamma foo  bar', 'beta alpha', 'alpha beta gamma', ''])
call cursor(4, 6)
let v:errmsg = ''
silent! execute "normal! d/^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('bar', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! vhdgN\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['alpha beta gamma', 'x alpha y beta z', '', 'gamma foo  bar', 'last foo line'])
call cursor(3, 10)
let v:errmsg = ''
silent! normal! 3N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['alpha beta gamma', '', 'x alpha y beta z', '  foo bar foo', 'last foo line', 'gamma foo  bar', 'bar', 'beta alpha'])
call cursor(1, 6)
let v:errmsg = ''
echo searchpos('gamma', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount()))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'x alpha y beta z', '', 'alpha beta gamma', 'bar'])
call cursor(2, 2)
let v:errmsg = ''
silent! execute '?bar?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?o?;/o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?alpha?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', 'beta alpha', 'bar', '  foo bar foo', ''])
call cursor(2, 8)
let v:errmsg = ''
silent! execute "normal! vedgN\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('alpha', 'n')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/zzz/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'gamma foo  bar', 'x alpha y beta z', '  foo bar foo', 'beta alpha', 'last foo line', 'alpha beta gamma'])
call cursor(2, 8)
let v:errmsg = ''
silent! execute "normal! ?bar?;/bar\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /beta/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ve2gN\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'bar', '  foo bar foo'])
call cursor(2, 3)
let v:errmsg = ''
echo search('^b', 'n')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d?gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', 'bar'])
call cursor(2, 7)
let v:errmsg = ''
echo searchpos('zzz', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('foo', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/foo/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['bar', 'x alpha y beta z', 'beta alpha'])
call cursor(1, 9)
let @/ = 'foo'
let v:errmsg = ''
echo searchpos('beta', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'alpha beta gamma', 'bar'])
call cursor(3, 5)
let v:errmsg = ''
silent! execute "normal! vygn\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?bar?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'bar', ''])
call cursor(3, 9)
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('beta', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'beta'})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['  foo bar foo', 'bar', 'alpha beta gamma', 'last foo line'])
call cursor(1, 1)
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?alpha\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount()))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', 'beta alpha', 'x alpha y beta z', '  foo bar foo', 'last foo line', 'bar', 'alpha beta gamma', ''])
call cursor(4, 9)
let v:errmsg = ''
echo searchpos('zzz', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/^b/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['beta alpha', 'gamma foo  bar', 'alpha beta gamma', 'x alpha y beta z', 'bar'])
call cursor(5, 6)
let v:errmsg = ''
silent! normal! 3n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('o', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['  foo bar foo', '', 'beta alpha', 'last foo line', 'gamma foo  bar', 'bar', 'x alpha y beta z'])
call cursor(1, 10)
let v:errmsg = ''
silent! execute "normal! ?^b?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['beta alpha', 'alpha beta gamma', '  foo bar foo', 'bar', 'x alpha y beta z', 'gamma foo  bar', 'last foo line'])
call cursor(2, 7)
let v:errmsg = ''
echo search('gamma', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', 'alpha beta gamma', 'x alpha y beta z', 'bar'])
call cursor(1, 2)
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2?o?;/bar\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', '', 'x alpha y beta z', 'beta alpha'])
call cursor(2, 8)
let v:errmsg = ''
silent! normal! 3N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/^b/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', '  foo bar foo', 'beta alpha', 'bar', 'gamma foo  bar', 'last foo line'])
call cursor(6, 6)
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', '', 'x alpha y beta z', 'gamma foo  bar', 'bar', '  foo bar foo', 'beta alpha', 'last foo line'])
call cursor(1, 2)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'last foo line', 'beta alpha', '', 'gamma foo  bar', 'alpha beta gamma', '  foo bar foo', 'x alpha y beta z'])
call cursor(3, 1)
let v:errmsg = ''
silent! normal! 3N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('zzz', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('gamma', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['gamma foo  bar', '', 'beta alpha', 'last foo line', '  foo bar foo', 'x alpha y beta z', 'bar', 'alpha beta gamma'])
call cursor(2, 2)
let @/ = 'foo'
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'beta'})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?beta?;/beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['alpha beta gamma', 'gamma foo  bar', '  foo bar foo', 'last foo line', '', 'x alpha y beta z', 'bar'])
call cursor(1, 9)
let v:errmsg = ''
echo searchpos('gamma', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', 'last foo line', '  foo bar foo', 'bar', '', 'gamma foo  bar'])
call cursor(3, 9)
let v:errmsg = ''
silent! execute "normal! /^b/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('bar', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('beta', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'bar', 'beta alpha', 'alpha beta gamma', '', '  foo bar foo', 'gamma foo  bar', 'last foo line'])
call cursor(5, 4)
let v:errmsg = ''
silent! execute "normal! y/zzz/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d?gamma?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', '  foo bar foo', 'beta alpha', 'last foo line', 'gamma foo  bar', 'x alpha y beta z', ''])
call cursor(1, 9)
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', '  foo bar foo', 'x alpha y beta z'])
call cursor(1, 9)
let v:errmsg = ''
silent! execute '?beta?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['', 'gamma foo  bar', 'last foo line', 'beta alpha', 'bar', '  foo bar foo', 'alpha beta gamma'])
call cursor(7, 5)
let v:errmsg = ''
silent! execute "normal! 2?bar\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'alpha beta gamma', 'x alpha y beta z', 'last foo line', 'beta alpha'])
call cursor(3, 9)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! ?zzz?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['x alpha y beta z', 'alpha beta gamma', 'beta alpha'])
call cursor(3, 3)
let v:errmsg = ''
silent! normal! 3N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('gamma', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'bar', 'last foo line'])
call cursor(2, 5)
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?beta?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'x alpha y beta z', '  foo bar foo', '', 'bar', 'last foo line', 'gamma foo  bar'])
call cursor(7, 7)
let v:errmsg = ''
silent! execute "normal! 2?foo?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'zzz'})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('zzz', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['bar', 'alpha beta gamma', 'last foo line', '', 'x alpha y beta z', 'beta alpha', 'gamma foo  bar'])
call cursor(7, 2)
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('bar', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /o/;/o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'beta alpha', 'bar', 'alpha beta gamma', '', '  foo bar foo', 'last foo line', 'gamma foo  bar'])
call cursor(6, 8)
let v:errmsg = ''
silent! execute '/foo/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', '', '  foo bar foo', 'last foo line', 'x alpha y beta z', 'gamma foo  bar', 'bar'])
call cursor(3, 6)
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'o', 'pos': [1, 1, 0]})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! vlcgnX\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?^b?;/alpha\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['bar', 'last foo line', '', 'gamma foo  bar'])
call cursor(3, 3)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! y/zzz/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('foo', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/bar/;/foo\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['alpha beta gamma', 'gamma foo  bar', '  foo bar foo', '', 'x alpha y beta z', 'bar', 'beta alpha'])
call cursor(6, 10)
let v:errmsg = ''
silent! execute "normal! y/^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['  foo bar foo', 'x alpha y beta z', '', 'alpha beta gamma', 'bar', 'gamma foo  bar', 'beta alpha'])
call cursor(3, 8)
let @/ = 'beta'
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('zzz', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'x alpha y beta z', '', '  foo bar foo', 'bar', 'gamma foo  bar', 'beta alpha', 'alpha beta gamma'])
call cursor(5, 3)
let v:errmsg = ''
echo sort(items(searchcount({'recompute': 1})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', 'beta alpha', 'last foo line', '', 'x alpha y beta z'])
call cursor(1, 3)
let v:errmsg = ''
silent! execute "normal! y/beta/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?zzz?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /beta/;/zzz\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['beta alpha', 'gamma foo  bar', 'last foo line', '  foo bar foo', 'alpha beta gamma', ''])
call cursor(2, 5)
let @/ = 'beta'
let v:errmsg = ''
echo sort(items(searchcount({'recompute': 1})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d?foo?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/^b/;/o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['alpha beta gamma', 'bar', 'beta alpha', '  foo bar foo', 'gamma foo  bar'])
call cursor(1, 2)
let v:errmsg = ''
echo sort(items(searchcount()))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('bar', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['beta alpha', 'last foo line', 'x alpha y beta z', 'gamma foo  bar', 'bar', '', 'alpha beta gamma', '  foo bar foo'])
call cursor(7, 8)
let v:errmsg = ''
silent! execute "normal! d/foo/;?zzz\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'bar', 'x alpha y beta z', 'gamma foo  bar', 'beta alpha', 'alpha beta gamma'])
call cursor(6, 1)
let v:errmsg = ''
silent! execute "normal! y/foo/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?beta?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('gamma', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?beta?;?gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', '', 'alpha beta gamma', 'gamma foo  bar', 'last foo line'])
call cursor(3, 10)
let v:errmsg = ''
silent! execute '/gamma/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('o', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', 'gamma foo  bar', 'last foo line', 'bar', 'x alpha y beta z', 'beta alpha'])
call cursor(1, 6)
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'alpha'})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/^b/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('^b', 'bw')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', '  foo bar foo', 'beta alpha', 'x alpha y beta z', 'last foo line', 'bar', 'gamma foo  bar'])
call cursor(4, 6)
let v:errmsg = ''
echo search('o', 'bW')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/alpha/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'bar'})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'zzz', 'maxcount': 2})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'alpha beta gamma', 'x alpha y beta z', 'bar', 'beta alpha'])
call cursor(2, 5)
let v:errmsg = ''
silent! execute "normal! d?beta?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('beta', 'bw')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', '', 'bar'])
call cursor(3, 1)
let v:errmsg = ''
silent! execute "normal! /bar/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /alpha\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', '  foo bar foo', 'bar', 'beta alpha', 'last foo line', 'x alpha y beta z', 'gamma foo  bar'])
call cursor(6, 2)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! vhgNgN\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/o/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', 'bar', 'x alpha y beta z', 'gamma foo  bar', '', 'beta alpha'])
call cursor(3, 2)
let v:errmsg = ''
silent! execute "normal! vh2gN\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ve2gN\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['bar', '  foo bar foo', 'beta alpha', 'gamma foo  bar', 'x alpha y beta z', ''])
call cursor(4, 10)
let v:errmsg = ''
silent! execute "normal! d?alpha?;?bar\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/o/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', 'beta alpha', '', 'bar', 'last foo line'])
call cursor(5, 1)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! 2/beta/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2?foo?;?zzz\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('^b', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', '  foo bar foo', 'gamma foo  bar', 'alpha beta gamma'])
call cursor(2, 4)
let v:errmsg = ''
silent! execute "normal! 2?foo?;/gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y?beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['  foo bar foo', 'x alpha y beta z', '', 'alpha beta gamma', 'bar'])
call cursor(3, 7)
let v:errmsg = ''
silent! execute "normal! 2/foo/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?alpha\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'beta alpha', 'alpha beta gamma'])
call cursor(3, 4)
let v:errmsg = ''
silent! execute "normal! /gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /foo/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma', 'beta alpha', 'bar', 'last foo line'])
call cursor(2, 4)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! ?beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /alpha/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/bar/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['gamma foo  bar', 'last foo line', '  foo bar foo', 'beta alpha', 'bar', 'x alpha y beta z', '', 'alpha beta gamma'])
call cursor(7, 2)
let v:errmsg = ''
echo search('^b', 'bw')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('beta', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'beta alpha', 'gamma foo  bar'])
call cursor(2, 6)
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?foo?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', '  foo bar foo', 'last foo line', 'alpha beta gamma', 'bar', 'gamma foo  bar'])
call cursor(3, 3)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! d?foo?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y?foo?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['x alpha y beta z', 'beta alpha', 'bar', 'alpha beta gamma', '  foo bar foo', '', 'gamma foo  bar'])
call cursor(5, 4)
let @/ = 'beta'
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'bar'})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
let @/ = '$'
silent! execute "normal! gngn\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['gamma foo  bar', '  foo bar foo', 'last foo line', 'x alpha y beta z', 'alpha beta gamma', 'bar', 'beta alpha'])
call cursor(4, 10)
let v:errmsg = ''
silent! execute '?o?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', '  foo bar foo', 'last foo line', 'alpha beta gamma'])
call cursor(3, 3)
let @/ = 'beta'
let v:errmsg = ''
silent! execute '/bar/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'gamma foo  bar', 'beta alpha', '  foo bar foo', 'alpha beta gamma', 'bar'])
call cursor(4, 9)
let @/ = 'foo'
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y?o?;?beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?beta?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['', 'beta alpha', 'last foo line', 'x alpha y beta z', 'gamma foo  bar'])
call cursor(4, 1)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! 2/zzz/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', 'x alpha y beta z', '  foo bar foo', 'beta alpha', 'last foo line', '', 'alpha beta gamma'])
call cursor(5, 10)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('bar', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'alpha beta gamma', 'x alpha y beta z', 'last foo line', 'gamma foo  bar', 'beta alpha', '  foo bar foo', 'bar'])
call cursor(3, 10)
let v:errmsg = ''
silent! execute "normal! y/^b/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('^b', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! vlgngn\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?foo?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', '', 'alpha beta gamma', 'gamma foo  bar', '  foo bar foo', 'beta alpha', 'x alpha y beta z'])
call cursor(2, 9)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! /gamma/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('gamma', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'beta alpha', 'x alpha y beta z', '  foo bar foo', 'alpha beta gamma', 'gamma foo  bar', 'bar'])
call cursor(6, 9)
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/beta/;?foo\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['gamma foo  bar', 'beta alpha', '  foo bar foo', 'bar', 'last foo line', 'alpha beta gamma'])
call cursor(1, 9)
let @/ = 'foo'
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('beta', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'beta alpha', ''])
call cursor(3, 2)
let @/ = 'beta'
let v:errmsg = ''
silent! execute '?o?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /foo/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?beta?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', '', 'x alpha y beta z'])
call cursor(3, 5)
let v:errmsg = ''
silent! execute "normal! /gamma/;?foo\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/beta/;?o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('o', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'bar', 'gamma foo  bar', '  foo bar foo', 'x alpha y beta z', 'alpha beta gamma'])
call cursor(5, 4)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! 2?alpha?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'beta alpha', 'bar', 'x alpha y beta z', '  foo bar foo'])
call cursor(3, 10)
let v:errmsg = ''
silent! execute "normal! ?o?;?beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d/o/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['beta alpha', '', 'last foo line', 'bar', 'gamma foo  bar'])
call cursor(2, 4)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! ?foo?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /foo\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'bar', 'gamma foo  bar', '', 'last foo line', 'alpha beta gamma', 'x alpha y beta z', 'beta alpha'])
call cursor(6, 2)
let v:errmsg = ''
silent! execute '?bar?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', 'x alpha y beta z', 'last foo line', 'beta alpha'])
call cursor(2, 2)
let v:errmsg = ''
echo searchpos('o', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'x alpha y beta z', 'beta alpha', '  foo bar foo', '', 'gamma foo  bar'])
call cursor(4, 7)
let v:errmsg = ''
silent! execute "normal! /foo/;/bar\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'last foo line', 'gamma foo  bar'])
call cursor(2, 5)
let v:errmsg = ''
silent! execute "normal! v2gN\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'recompute': 1})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['x alpha y beta z', 'gamma foo  bar', 'alpha beta gamma', 'beta alpha', 'bar', '', 'last foo line', '  foo bar foo'])
call cursor(1, 6)
let @/ = 'beta'
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'alpha beta gamma', '', 'gamma foo  bar', 'bar', 'x alpha y beta z', '  foo bar foo'])
call cursor(5, 7)
let @/ = 'beta'
let v:errmsg = ''
echo search('o', 'c')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?bar\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('bar', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
let @/ = '^  '
silent! execute "normal! gN\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'gamma foo  bar', 'alpha beta gamma', 'last foo line', ''])
call cursor(4, 1)
let v:errmsg = ''
silent! execute "normal! ?^b?;?o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', 'beta alpha', 'gamma foo  bar', '  foo bar foo', '', 'x alpha y beta z'])
call cursor(5, 3)
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'zzz', 'maxcount': 2})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?^b?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d/beta/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('gamma', 'bW')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['  foo bar foo', 'gamma foo  bar', 'bar', ''])
call cursor(4, 8)
let v:errmsg = ''
silent! execute '/foo/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/gamma/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('gamma', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', 'x alpha y beta z', 'bar', 'alpha beta gamma', '', 'last foo line', 'beta alpha', '  foo bar foo'])
call cursor(8, 2)
let v:errmsg = ''
silent! execute '?alpha?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /beta/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?bar?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'bar', 'gamma foo  bar'])
call cursor(3, 3)
let @/ = 'foo'
let v:errmsg = ''
echo searchpos('gamma', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['last foo line', 'gamma foo  bar', 'beta alpha'])
call cursor(2, 7)
let v:errmsg = ''
silent! execute "normal! d?alpha?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', '  foo bar foo', 'alpha beta gamma', 'beta alpha'])
call cursor(4, 6)
let v:errmsg = ''
silent! execute "normal! d/zzz/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /gamma/;?alpha\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', 'last foo line', '', 'bar', 'x alpha y beta z'])
call cursor(4, 4)
let v:errmsg = ''
silent! execute "normal! /^b/;?o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'bar', 'alpha beta gamma', '', '  foo bar foo', 'gamma foo  bar'])
call cursor(3, 7)
let v:errmsg = ''
silent! execute "normal! y?gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['beta alpha', 'gamma foo  bar', 'x alpha y beta z', 'last foo line', 'bar'])
call cursor(1, 9)
let v:errmsg = ''
echo sort(items(searchcount({'pattern': '^b'})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', '  foo bar foo', 'alpha beta gamma'])
call cursor(2, 1)
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'zzz', 'pos': [1, 1, 0]})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('bar', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', '', 'gamma foo  bar', 'bar', '  foo bar foo', 'beta alpha'])
call cursor(4, 2)
let @/ = 'foo'
let v:errmsg = ''
echo sort(items(searchcount()))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('gamma', 'bw')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2?^b?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['', '  foo bar foo', 'x alpha y beta z', 'last foo line', 'beta alpha'])
call cursor(3, 9)
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('bar', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('foo', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', '  foo bar foo', 'bar', 'x alpha y beta z', 'alpha beta gamma'])
call cursor(2, 3)
let @/ = 'foo'
let v:errmsg = ''
echo search('gamma', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'gamma', 'maxcount': 2})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('^b', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', '', 'last foo line', 'gamma foo  bar', 'alpha beta gamma', 'x alpha y beta z', 'bar'])
call cursor(2, 9)
let v:errmsg = ''
silent! execute "normal! 2?o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/^b/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2?o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', '  foo bar foo', 'x alpha y beta z', 'last foo line'])
call cursor(1, 8)
let v:errmsg = ''
silent! execute '?^b?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', 'last foo line', 'bar', 'gamma foo  bar', '', 'x alpha y beta z'])
call cursor(1, 9)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('zzz', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'beta alpha', 'alpha beta gamma', '  foo bar foo', '', 'last foo line', 'gamma foo  bar'])
call cursor(5, 4)
let v:errmsg = ''
echo search('foo', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['last foo line', 'alpha beta gamma', '', 'gamma foo  bar', 'x alpha y beta z'])
call cursor(1, 1)
let @/ = 'beta'
let v:errmsg = ''
silent! execute '?alpha?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y?zzz?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?foo?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'last foo line', 'alpha beta gamma', 'gamma foo  bar'])
call cursor(2, 4)
let v:errmsg = ''
echo searchpos('zzz', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'bar', 'gamma foo  bar'])
call cursor(3, 6)
let v:errmsg = ''
echo search('^b', 'bW')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('o', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'bar', 'gamma foo  bar', 'alpha beta gamma', '  foo bar foo', 'beta alpha', 'last foo line'])
call cursor(4, 10)
let v:errmsg = ''
echo searchpos('bar', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/o/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! vlgn\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', 'alpha beta gamma', 'beta alpha', 'x alpha y beta z', 'last foo line', 'bar', ''])
call cursor(5, 3)
let @/ = 'foo'
let v:errmsg = ''
silent! normal! 3N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('^b', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'gamma foo  bar', 'alpha beta gamma', 'x alpha y beta z', 'last foo line', '', '  foo bar foo'])
call cursor(3, 3)
let v:errmsg = ''
silent! execute "normal! /o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('bar', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', 'beta alpha', 'bar', '', 'x alpha y beta z'])
call cursor(5, 3)
let @/ = 'beta'
let v:errmsg = ''
echo search('gamma', 'c')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d?alpha?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['x alpha y beta z', 'gamma foo  bar', 'alpha beta gamma', 'bar', '', 'beta alpha'])
call cursor(2, 7)
let @/ = 'foo'
let v:errmsg = ''
echo searchpos('^b', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('^b', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?gamma?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['', 'beta alpha', 'alpha beta gamma', 'x alpha y beta z', 'last foo line'])
call cursor(4, 3)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! /^b/;/beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d/beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/^b/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('zzz', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['  foo bar foo', 'bar', 'x alpha y beta z', '', 'beta alpha'])
call cursor(4, 7)
let v:errmsg = ''
silent! execute "normal! 2?alpha?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?foo?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'gamma foo  bar', 'bar', '', 'x alpha y beta z', 'last foo line', 'alpha beta gamma', 'beta alpha'])
call cursor(3, 7)
let v:errmsg = ''
silent! execute "normal! gngn\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d?bar?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('o', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', 'last foo line', '  foo bar foo', 'gamma foo  bar', '', 'bar', 'beta alpha'])
call cursor(1, 3)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! veygn\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?alpha\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'beta alpha', 'gamma foo  bar', 'alpha beta gamma', 'last foo line', '', '  foo bar foo', 'x alpha y beta z'])
call cursor(8, 2)
let v:errmsg = ''
echo searchpos('alpha', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'bar', 'beta alpha', '  foo bar foo', '', 'x alpha y beta z', 'alpha beta gamma'])
call cursor(7, 5)
let v:errmsg = ''
echo search('foo', 'c')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount()))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'zzz', 'maxcount': 2})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('zzz', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', '', 'last foo line', 'gamma foo  bar', '  foo bar foo'])
call cursor(1, 10)
let v:errmsg = ''
silent! execute "normal! 2/^b/;/gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /gamma/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/beta/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['beta alpha', 'last foo line', 'bar', 'alpha beta gamma', 'gamma foo  bar', '  foo bar foo'])
call cursor(5, 10)
let v:errmsg = ''
silent! execute '?^b?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'x alpha y beta z', 'alpha beta gamma', 'last foo line', 'beta alpha'])
call cursor(1, 1)
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'gamma', 'maxcount': 2})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', '', 'last foo line', 'alpha beta gamma', '  foo bar foo', 'x alpha y beta z', 'bar'])
call cursor(6, 1)
let v:errmsg = ''
silent! execute "normal! 2/zzz/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'bar'})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('foo', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('alpha', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['bar', 'beta alpha', 'x alpha y beta z', '  foo bar foo', '', 'last foo line', 'gamma foo  bar', 'alpha beta gamma'])
call cursor(8, 2)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! /bar/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('^b', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'alpha beta gamma', 'bar'])
call cursor(1, 8)
let v:errmsg = ''
silent! execute "normal! 2?gamma?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y?gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'beta alpha', 'x alpha y beta z', '  foo bar foo'])
call cursor(3, 6)
let v:errmsg = ''
silent! execute "normal! 2?alpha?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('gamma', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', 'last foo line', 'beta alpha', 'bar', 'alpha beta gamma', '  foo bar foo', ''])
call cursor(3, 5)
let v:errmsg = ''
silent! execute '?alpha?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'last foo line', 'gamma foo  bar', 'bar', 'beta alpha', '  foo bar foo', 'x alpha y beta z'])
call cursor(1, 7)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! vldgn\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('^b', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! vdgn\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?gamma?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['gamma foo  bar', 'alpha beta gamma', 'beta alpha', 'bar'])
call cursor(3, 8)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! 2/o/;?^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount()))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?bar?;?alpha\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', '  foo bar foo', 'alpha beta gamma'])
call cursor(3, 6)
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /^b/;?bar\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['beta alpha', 'alpha beta gamma', 'last foo line', '', 'gamma foo  bar'])
call cursor(5, 2)
let v:errmsg = ''
echo searchpos('alpha', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/^b/;/o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('foo', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/^b/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'x alpha y beta z', '', '  foo bar foo', 'beta alpha', 'alpha beta gamma', 'gamma foo  bar', 'bar'])
call cursor(2, 3)
let v:errmsg = ''
let @/ = 'o'
silent! execute "normal! 2gn\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/gamma/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount()))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'gamma foo  bar', 'x alpha y beta z', '  foo bar foo', 'alpha beta gamma'])
call cursor(5, 7)
let v:errmsg = ''
silent! execute "normal! /zzz\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'x alpha y beta z', '', '  foo bar foo', 'gamma foo  bar', 'alpha beta gamma', 'beta alpha', 'bar'])
call cursor(6, 5)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! ?gamma?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?bar?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/alpha/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?foo?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['gamma foo  bar', 'beta alpha', '  foo bar foo', 'last foo line', '', 'alpha beta gamma'])
call cursor(2, 8)
let v:errmsg = ''
echo searchpos('o', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'o', 'maxcount': 2})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d?gamma?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', 'bar', 'beta alpha', 'last foo line', '', 'gamma foo  bar'])
call cursor(3, 1)
let @/ = 'foo'
let v:errmsg = ''
echo search('zzz', 'n')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'recompute': 1})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'zzz'})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('beta', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'beta alpha', 'gamma foo  bar', '', 'bar', 'alpha beta gamma', '  foo bar foo', 'last foo line'])
call cursor(4, 2)
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! gNgN\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?^b?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /bar\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'beta alpha', '  foo bar foo'])
call cursor(2, 3)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! /foo/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('^b', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?^b?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /foo\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'alpha beta gamma', 'beta alpha', 'gamma foo  bar', 'bar', 'last foo line', '  foo bar foo'])
call cursor(5, 10)
let v:errmsg = ''
echo searchpos('beta', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'recompute': 1})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['last foo line', 'beta alpha', 'x alpha y beta z', 'gamma foo  bar', '  foo bar foo', 'alpha beta gamma'])
call cursor(1, 6)
let v:errmsg = ''
silent! execute "normal! 2?^b?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?gamma?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?bar?;/bar\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', '', '  foo bar foo', 'bar', 'beta alpha', 'last foo line', 'x alpha y beta z', 'gamma foo  bar'])
call cursor(8, 6)
let v:errmsg = ''
silent! execute "normal! ?alpha?;/^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'alpha beta gamma', 'x alpha y beta z', 'gamma foo  bar', ''])
call cursor(2, 9)
let v:errmsg = ''
echo searchpos('bar', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', '', 'x alpha y beta z'])
call cursor(1, 3)
let @/ = 'beta'
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['x alpha y beta z', '  foo bar foo', 'alpha beta gamma', 'gamma foo  bar', '', 'bar'])
call cursor(2, 3)
let @/ = 'beta'
let v:errmsg = ''
echo searchpos('bar', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/alpha/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', 'last foo line', 'x alpha y beta z', '  foo bar foo', 'beta alpha', '', 'gamma foo  bar'])
call cursor(6, 4)
let v:errmsg = ''
echo search('beta', 'n')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('zzz', 'bW')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'bar', 'x alpha y beta z', '  foo bar foo', 'last foo line', 'gamma foo  bar', 'alpha beta gamma', ''])
call cursor(1, 3)
let v:errmsg = ''
echo searchpos('alpha', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('gamma', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! dgn\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'beta alpha', '', 'alpha beta gamma', 'bar', 'gamma foo  bar'])
call cursor(4, 4)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! ?foo?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?foo?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'bar', 'alpha beta gamma', 'gamma foo  bar'])
call cursor(3, 6)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! d?^b?;?foo\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'last foo line', '', 'beta alpha', 'gamma foo  bar', '  foo bar foo'])
call cursor(3, 1)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', '  foo bar foo', 'x alpha y beta z'])
call cursor(3, 10)
let v:errmsg = ''
silent! execute '?gamma?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount()))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'alpha beta gamma', 'last foo line', 'gamma foo  bar', '  foo bar foo'])
call cursor(5, 9)
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'beta alpha', 'bar', '', 'alpha beta gamma', 'x alpha y beta z', 'last foo line'])
call cursor(1, 5)
let v:errmsg = ''
silent! execute '/zzz/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y?zzz\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['beta alpha', '  foo bar foo', 'bar', 'gamma foo  bar', 'alpha beta gamma', ''])
call cursor(3, 1)
let v:errmsg = ''
silent! execute "normal! y/beta/;?bar\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', '  foo bar foo', '', 'beta alpha', 'gamma foo  bar', 'x alpha y beta z'])
call cursor(1, 10)
let v:errmsg = ''
silent! normal! 3N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/foo/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', '  foo bar foo', 'alpha beta gamma', 'beta alpha', 'last foo line', 'x alpha y beta z', 'bar', 'gamma foo  bar'])
call cursor(4, 1)
let @/ = 'foo'
let v:errmsg = ''
echo searchpos('beta', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['last foo line', 'beta alpha', 'gamma foo  bar', 'alpha beta gamma', 'x alpha y beta z'])
call cursor(4, 1)
let v:errmsg = ''
silent! execute "normal! 2?gamma?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! vlgN\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d/alpha/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', 'beta alpha', '', 'x alpha y beta z'])
call cursor(2, 8)
let v:errmsg = ''
silent! execute "normal! ?gamma?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', '', 'x alpha y beta z', 'bar', '  foo bar foo', 'alpha beta gamma', 'gamma foo  bar', 'beta alpha'])
call cursor(8, 8)
let v:errmsg = ''
echo sort(items(searchcount({'recompute': 1})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
let @/ = '^'
silent! execute "normal! vedgn\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('zzz', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'last foo line', 'alpha beta gamma', 'gamma foo  bar', '  foo bar foo'])
call cursor(2, 9)
let v:errmsg = ''
silent! execute "normal! gn\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ve2gN\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/o/;/^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('zzz', 'bW')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['bar', 'alpha beta gamma', 'last foo line', 'beta alpha', ''])
call cursor(3, 9)
let v:errmsg = ''
silent! execute '?o?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d/gamma/;/zzz\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'alpha beta gamma', 'last foo line', '  foo bar foo'])
call cursor(4, 4)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! d/foo/;?gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/foo/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('foo', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma', 'beta alpha', 'x alpha y beta z', 'gamma foo  bar', 'last foo line'])
call cursor(3, 8)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! 2/gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2?foo?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', 'last foo line', 'beta alpha', 'bar', 'gamma foo  bar'])
call cursor(4, 1)
let v:errmsg = ''
silent! execute "normal! ?alpha?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('o', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('foo', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', '', 'x alpha y beta z', 'bar', 'alpha beta gamma', '  foo bar foo'])
call cursor(5, 5)
let v:errmsg = ''
echo searchpos('zzz', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'alpha beta gamma', 'bar', 'beta alpha', 'last foo line'])
call cursor(3, 2)
let v:errmsg = ''
silent! execute '?foo?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/beta/;/^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', '', 'beta alpha', 'gamma foo  bar', 'last foo line', 'alpha beta gamma', 'x alpha y beta z'])
call cursor(3, 3)
let v:errmsg = ''
silent! execute "normal! d/foo/;/beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'gamma foo  bar', 'x alpha y beta z', 'bar', '', '  foo bar foo', 'beta alpha'])
call cursor(6, 4)
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?zzz?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', 'last foo line', 'bar'])
call cursor(1, 3)
let v:errmsg = ''
silent! execute "normal! 2?zzz?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'beta alpha', 'alpha beta gamma', '', 'gamma foo  bar', 'bar'])
call cursor(1, 1)
let v:errmsg = ''
silent! execute "normal! /bar\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', 'x alpha y beta z', 'beta alpha', '  foo bar foo', ''])
call cursor(3, 3)
let v:errmsg = ''
silent! execute '?alpha?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'bar', 'beta alpha', 'gamma foo  bar', ''])
call cursor(1, 3)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! y/foo\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('bar', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'bar', 'alpha beta gamma', 'x alpha y beta z', 'last foo line', 'gamma foo  bar', '  foo bar foo', ''])
call cursor(5, 3)
let @/ = 'foo'
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['x alpha y beta z', '  foo bar foo', 'last foo line', '', 'bar', 'beta alpha'])
call cursor(5, 4)
let @/ = 'foo'
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('beta', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d?o?;?^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', 'x alpha y beta z', 'beta alpha', 'last foo line'])
call cursor(5, 2)
let v:errmsg = ''
echo search('o', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('bar', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('zzz', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?gamma?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'last foo line', 'x alpha y beta z', 'alpha beta gamma', 'gamma foo  bar'])
call cursor(2, 10)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /bar/;?foo\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('^b', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['x alpha y beta z', 'bar', 'beta alpha', 'last foo line', 'alpha beta gamma'])
call cursor(1, 7)
let v:errmsg = ''
silent! execute "normal! ?^b?;?o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'recompute': 1})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', '  foo bar foo', 'bar', 'alpha beta gamma'])
call cursor(4, 7)
let v:errmsg = ''
silent! execute "normal! y?bar?;/^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /gamma/;?alpha\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'last foo line', 'gamma foo  bar', 'alpha beta gamma', '', 'x alpha y beta z', '  foo bar foo'])
call cursor(1, 9)
let v:errmsg = ''
silent! execute "normal! 2/gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/alpha/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount()))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('^b', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'bar', '  foo bar foo', '', 'gamma foo  bar', 'beta alpha'])
call cursor(3, 8)
let v:errmsg = ''
silent! execute '/alpha/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['x alpha y beta z', '', 'gamma foo  bar', '  foo bar foo'])
call cursor(2, 3)
let v:errmsg = ''
silent! execute "normal! 2?gamma?;?gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['bar', '', 'beta alpha', 'x alpha y beta z', 'last foo line', 'alpha beta gamma'])
call cursor(6, 8)
let @/ = 'beta'
let v:errmsg = ''
echo searchpos('^b', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d?^b?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('^b', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('bar', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', '  foo bar foo', ''])
call cursor(2, 5)
let @/ = 'foo'
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /zzz/;?foo\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['bar', 'last foo line', 'gamma foo  bar', '  foo bar foo', '', 'alpha beta gamma', 'beta alpha', 'x alpha y beta z'])
call cursor(6, 5)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['gamma foo  bar', '  foo bar foo', 'beta alpha', '', 'x alpha y beta z', 'last foo line'])
call cursor(6, 5)
let @/ = 'beta'
let v:errmsg = ''
echo search('bar', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', 'alpha beta gamma', 'beta alpha', 'x alpha y beta z', 'last foo line', '  foo bar foo', 'bar'])
call cursor(3, 6)
let @/ = 'foo'
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['', '  foo bar foo', 'beta alpha', 'last foo line', 'gamma foo  bar', 'bar'])
call cursor(3, 6)
let @/ = 'foo'
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'beta alpha', '', 'x alpha y beta z', 'alpha beta gamma', 'gamma foo  bar'])
call cursor(1, 6)
let @/ = 'beta'
let v:errmsg = ''
echo searchpos('foo', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d?gamma?;?o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'beta', 'maxcount': 2})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['last foo line', 'alpha beta gamma', 'x alpha y beta z', '  foo bar foo'])
call cursor(4, 2)
let v:errmsg = ''
echo searchpos('alpha', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('beta', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'alpha beta gamma', 'bar', 'gamma foo  bar', 'beta alpha', '  foo bar foo', '', 'last foo line'])
call cursor(8, 5)
let v:errmsg = ''
echo searchpos('zzz', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?foo\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?o?;/zzz\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', '', 'gamma foo  bar', 'x alpha y beta z', 'last foo line', 'bar', '  foo bar foo'])
call cursor(2, 4)
let v:errmsg = ''
silent! execute '?o?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/foo/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount()))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('bar', 'c')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['bar', 'last foo line', 'beta alpha', '', 'gamma foo  bar', 'x alpha y beta z', 'alpha beta gamma'])
call cursor(2, 7)
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2?bar?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/beta/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['bar', '', 'last foo line', 'gamma foo  bar', 'alpha beta gamma', 'x alpha y beta z'])
call cursor(3, 4)
let @/ = 'beta'
let v:errmsg = ''
let @/ = '$'
silent! execute "normal! vlgN\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', 'last foo line', '', 'beta alpha'])
call cursor(1, 5)
let v:errmsg = ''
silent! execute '/bar/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /foo\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y?foo?;?foo\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('zzz', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', '  foo bar foo', 'alpha beta gamma', 'gamma foo  bar', 'last foo line'])
call cursor(2, 5)
let v:errmsg = ''
silent! execute "normal! /gamma/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/alpha/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', 'last foo line', '', 'beta alpha', '  foo bar foo', 'gamma foo  bar', 'bar', 'x alpha y beta z'])
call cursor(4, 3)
let v:errmsg = ''
silent! execute "normal! ?^b?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?alpha?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/^b/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('foo', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'beta alpha', 'alpha beta gamma', 'x alpha y beta z', 'gamma foo  bar', '  foo bar foo', '', 'bar'])
call cursor(1, 1)
let @/ = 'foo'
let v:errmsg = ''
echo sort(items(searchcount({'pattern': '^b', 'maxcount': 2})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['bar', 'beta alpha', 'gamma foo  bar', 'alpha beta gamma', '  foo bar foo', 'x alpha y beta z', '', 'last foo line'])
call cursor(3, 6)
let @/ = 'beta'
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y?beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?o?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/gamma/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['last foo line', '  foo bar foo', '', 'bar'])
call cursor(1, 7)
let @/ = 'foo'
let v:errmsg = ''
echo searchpos('gamma', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('beta', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', '', 'last foo line', 'bar', '  foo bar foo', 'beta alpha', 'gamma foo  bar', 'alpha beta gamma'])
call cursor(6, 4)
let v:errmsg = ''
echo searchpos('zzz', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'x alpha y beta z', 'bar', 'last foo line', 'beta alpha'])
call cursor(3, 10)
let @/ = 'beta'
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/gamma/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['', 'beta alpha', 'last foo line', '  foo bar foo', 'alpha beta gamma'])
call cursor(2, 7)
let v:errmsg = ''
echo searchpos('alpha', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'beta alpha', 'gamma foo  bar', 'x alpha y beta z'])
call cursor(2, 2)
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'bar', 'pos': [1, 1, 0]})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', 'alpha beta gamma', '', 'bar', 'x alpha y beta z', 'last foo line', 'beta alpha'])
call cursor(1, 7)
let @/ = 'beta'
let v:errmsg = ''
echo searchpos('^b', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('beta', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('zzz', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('gamma', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'last foo line', '  foo bar foo', '', 'alpha beta gamma', 'gamma foo  bar'])
call cursor(2, 10)
let v:errmsg = ''
echo searchpos('bar', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['x alpha y beta z', 'last foo line', 'gamma foo  bar'])
call cursor(2, 6)
let v:errmsg = ''
echo searchpos('o', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/^b/;?beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'beta', 'pos': [1, 1, 0]})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['beta alpha', 'bar', 'x alpha y beta z', 'alpha beta gamma', 'last foo line', '  foo bar foo'])
call cursor(3, 8)
let v:errmsg = ''
silent! execute '?alpha?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('bar', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/o/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'beta alpha', 'bar', 'gamma foo  bar', '', '  foo bar foo'])
call cursor(4, 2)
let @/ = 'beta'
let v:errmsg = ''
echo searchpos('bar', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?bar?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y?zzz?;?gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', '  foo bar foo', 'x alpha y beta z'])
call cursor(1, 9)
let v:errmsg = ''
silent! execute "normal! d/o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'alpha beta gamma', 'x alpha y beta z', '', 'last foo line', 'gamma foo  bar'])
call cursor(2, 8)
let v:errmsg = ''
silent! execute "normal! y/gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d/foo/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! vlygn\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['', 'bar', 'last foo line', 'alpha beta gamma', 'x alpha y beta z'])
call cursor(3, 1)
let v:errmsg = ''
silent! execute "normal! ?bar\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', '', 'gamma foo  bar', 'last foo line'])
call cursor(3, 9)
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y?alpha?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', '', 'beta alpha', 'gamma foo  bar', 'bar'])
call cursor(3, 7)
let v:errmsg = ''
silent! execute "normal! y/bar\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', '  foo bar foo'])
call cursor(2, 4)
let v:errmsg = ''
silent! execute '?beta?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2?gamma?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', '  foo bar foo', 'last foo line'])
call cursor(1, 1)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! ve2gN\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /zzz\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y?foo?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?foo?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['x alpha y beta z', '', '  foo bar foo', 'gamma foo  bar', 'alpha beta gamma'])
call cursor(2, 4)
let v:errmsg = ''
silent! execute "normal! ?zzz?;?^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('^b', 'bw')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d/bar/;/beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'gamma foo  bar', '', 'alpha beta gamma', '  foo bar foo', 'bar'])
call cursor(5, 4)
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'beta', 'pos': [1, 1, 0]})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y?foo\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('beta', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'x alpha y beta z', '  foo bar foo', '', 'beta alpha', 'alpha beta gamma', 'bar', 'gamma foo  bar'])
call cursor(8, 7)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! y?o?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'x alpha y beta z', 'beta alpha', 'alpha beta gamma', '  foo bar foo', 'bar'])
call cursor(6, 3)
let @/ = 'foo'
let v:errmsg = ''
echo sort(items(searchcount()))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d/zzz/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d/zzz/;/^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'bar', 'alpha beta gamma', 'beta alpha', 'x alpha y beta z', 'gamma foo  bar', 'last foo line'])
call cursor(4, 7)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! ?^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'alpha beta gamma', 'beta alpha', 'bar'])
call cursor(2, 1)
let v:errmsg = ''
silent! execute "normal! y?foo?;/gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/bar/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['last foo line', 'beta alpha', 'bar', ''])
call cursor(4, 2)
let @/ = 'foo'
let v:errmsg = ''
echo searchpos('foo', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! v2gN\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?bar?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['last foo line', 'bar', 'x alpha y beta z', 'alpha beta gamma'])
call cursor(3, 5)
let v:errmsg = ''
echo searchpos('^b', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /zzz/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', 'alpha beta gamma', 'last foo line', 'bar', 'beta alpha', 'x alpha y beta z'])
call cursor(3, 8)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! d?^b?;?bar\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'bar', 'beta alpha', 'x alpha y beta z'])
call cursor(1, 4)
let v:errmsg = ''
echo searchpos('gamma', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/^b/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d?bar?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'alpha beta gamma', '', 'beta alpha', 'gamma foo  bar', 'last foo line'])
call cursor(6, 9)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('foo', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('foo', 'n')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'alpha beta gamma', 'beta alpha', 'bar', '', 'gamma foo  bar', '  foo bar foo'])
call cursor(2, 2)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! y?gamma?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/o/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', '  foo bar foo', '', 'beta alpha'])
call cursor(2, 2)
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('bar', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'beta alpha', 'alpha beta gamma', 'gamma foo  bar', '  foo bar foo', 'last foo line', 'bar'])
call cursor(6, 7)
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! gn\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d?zzz\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', '  foo bar foo', 'bar', '', 'x alpha y beta z', 'last foo line'])
call cursor(5, 3)
let v:errmsg = ''
echo sort(items(searchcount()))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'bar', 'gamma foo  bar', 'alpha beta gamma', 'last foo line', 'beta alpha'])
call cursor(1, 6)
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('zzz', 'n')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['beta alpha', 'x alpha y beta z', '  foo bar foo', 'bar', 'last foo line', 'alpha beta gamma', ''])
call cursor(3, 1)
let v:errmsg = ''
echo searchpos('beta', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /alpha/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /foo/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'bar', 'beta alpha', '  foo bar foo', 'x alpha y beta z', 'last foo line'])
call cursor(1, 10)
let @/ = 'foo'
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'zzz'})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'alpha beta gamma', 'last foo line', 'gamma foo  bar', 'bar', 'beta alpha', '  foo bar foo'])
call cursor(5, 8)
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', 'bar', 'last foo line'])
call cursor(4, 7)
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('foo', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'beta alpha', 'x alpha y beta z', 'alpha beta gamma', '', 'last foo line'])
call cursor(1, 4)
let v:errmsg = ''
silent! execute "normal! 2/^b/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('foo', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /foo\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', '', 'alpha beta gamma'])
call cursor(3, 9)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! 2/^b/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', 'gamma foo  bar', '', '  foo bar foo', 'last foo line', 'bar', 'x alpha y beta z'])
call cursor(5, 8)
let v:errmsg = ''
silent! execute '/gamma/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('beta', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['x alpha y beta z', 'gamma foo  bar', '', 'last foo line', 'beta alpha', '  foo bar foo', 'bar'])
call cursor(4, 9)
let v:errmsg = ''
silent! execute "normal! 2/gamma/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', '', '  foo bar foo'])
call cursor(3, 10)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! 2/gamma/;/gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2?bar\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/^b/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'bar', 'gamma foo  bar', 'x alpha y beta z', 'beta alpha', 'last foo line'])
call cursor(2, 3)
let v:errmsg = ''
echo searchpos('alpha', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('alpha', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('foo', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'gamma foo  bar', '  foo bar foo', 'x alpha y beta z', '', 'last foo line', 'beta alpha', 'alpha beta gamma'])
call cursor(5, 2)
let v:errmsg = ''
silent! execute '?^b?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'alpha beta gamma', ''])
call cursor(1, 2)
let v:errmsg = ''
silent! execute '?zzz?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?^b?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2?beta?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['last foo line', '  foo bar foo', '', 'bar', 'x alpha y beta z', 'alpha beta gamma', 'gamma foo  bar'])
call cursor(4, 9)
let v:errmsg = ''
silent! execute "normal! vgNgN\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'gamma foo  bar', 'beta alpha'])
call cursor(3, 8)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'alpha beta gamma', '', 'x alpha y beta z', '  foo bar foo', 'last foo line', 'gamma foo  bar'])
call cursor(6, 7)
let v:errmsg = ''
silent! execute "normal! d?alpha?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/gamma/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?zzz?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'bar', 'alpha beta gamma', 'last foo line', 'gamma foo  bar', 'x alpha y beta z'])
call cursor(3, 5)
let @/ = 'foo'
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'zzz', 'pos': [1, 1, 0]})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d/^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['', 'beta alpha', '  foo bar foo', 'x alpha y beta z', 'gamma foo  bar'])
call cursor(1, 2)
let v:errmsg = ''
silent! execute "normal! d/^b/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/bar/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['x alpha y beta z', '', 'last foo line', 'gamma foo  bar', '  foo bar foo', 'alpha beta gamma', 'bar'])
call cursor(1, 10)
let @/ = 'beta'
let v:errmsg = ''
echo searchpos('^b', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'foo', 'maxcount': 2})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'beta alpha', 'alpha beta gamma', 'gamma foo  bar', 'last foo line'])
call cursor(5, 9)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! y/o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'bar', 'x alpha y beta z', ''])
call cursor(3, 5)
let @/ = 'beta'
let v:errmsg = ''
echo search('zzz', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('o', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('o', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'beta alpha', 'x alpha y beta z', 'gamma foo  bar', 'last foo line', 'alpha beta gamma', 'bar', ''])
call cursor(2, 1)
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?zzz?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'gamma foo  bar', 'beta alpha', '', 'bar', 'last foo line'])
call cursor(1, 3)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! /gamma/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/^b/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'gamma foo  bar', '', 'alpha beta gamma', '  foo bar foo'])
call cursor(4, 8)
let v:errmsg = ''
silent! execute "normal! ?gamma?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('foo', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'gamma foo  bar', 'last foo line', 'alpha beta gamma'])
call cursor(2, 8)
let @/ = 'foo'
let v:errmsg = ''
silent! normal! 3n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/o/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', 'last foo line', 'bar', 'gamma foo  bar', '  foo bar foo'])
call cursor(2, 2)
let v:errmsg = ''
silent! execute "normal! d/foo\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount()))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d/alpha/;/^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'last foo line', 'bar', 'alpha beta gamma', '  foo bar foo', 'beta alpha'])
call cursor(3, 10)
let v:errmsg = ''
silent! execute "normal! /zzz/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'foo', 'pos': [1, 1, 0]})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?zzz?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'bar', 'gamma foo  bar', 'last foo line'])
call cursor(2, 2)
let v:errmsg = ''
echo searchpos('zzz', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('foo', 'bW')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/o/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['x alpha y beta z', '', 'gamma foo  bar', 'last foo line', 'bar', '  foo bar foo', 'alpha beta gamma', 'beta alpha'])
call cursor(8, 10)
let v:errmsg = ''
silent! execute "normal! 2?zzz?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'gamma foo  bar', 'bar', 'alpha beta gamma', 'x alpha y beta z', '', '  foo bar foo'])
call cursor(5, 5)
let @/ = 'beta'
let v:errmsg = ''
echo search('bar', 'bw')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'last foo line', 'bar', 'gamma foo  bar'])
call cursor(1, 7)
let @/ = 'foo'
let v:errmsg = ''
silent! execute '/bar/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/^b/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', '  foo bar foo', 'x alpha y beta z', 'bar', 'alpha beta gamma'])
call cursor(5, 5)
let @/ = 'beta'
let v:errmsg = ''
silent! execute '/zzz/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2?foo?;?foo\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d/^b/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('zzz', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['gamma foo  bar', '  foo bar foo', 'beta alpha', 'last foo line', 'bar', 'x alpha y beta z', 'alpha beta gamma', ''])
call cursor(4, 3)
let v:errmsg = ''
echo search('alpha', 'c')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', 'x alpha y beta z', 'bar', 'gamma foo  bar', '  foo bar foo'])
call cursor(3, 2)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! d/alpha/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '/bar/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', '  foo bar foo', 'alpha beta gamma', 'gamma foo  bar', ''])
call cursor(1, 8)
let v:errmsg = ''
silent! normal! 3n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?foo?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! d/alpha/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', 'alpha beta gamma', 'x alpha y beta z'])
call cursor(1, 3)
let v:errmsg = ''
silent! execute "normal! 2?beta?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/foo\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'last foo line', '  foo bar foo', 'bar', 'alpha beta gamma', 'gamma foo  bar'])
call cursor(5, 5)
let v:errmsg = ''
echo searchpos('foo', 'W')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?gamma?;/beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y?zzz?;/beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('alpha', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['bar', '  foo bar foo', 'beta alpha', '', 'alpha beta gamma', 'gamma foo  bar', 'last foo line', 'x alpha y beta z'])
call cursor(2, 2)
let v:errmsg = ''
silent! execute '\?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['alpha beta gamma', 'beta alpha', 'x alpha y beta z', 'bar'])
call cursor(4, 3)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! /foo/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('zzz', 'bW')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'last foo line', 'gamma foo  bar', '  foo bar foo', ''])
call cursor(1, 4)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! y?alpha?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', 'last foo line', 'gamma foo  bar', '', 'x alpha y beta z', 'beta alpha', 'bar', '  foo bar foo'])
call cursor(4, 10)
let v:errmsg = ''
silent! execute "normal! 2/gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2?gamma?;/gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['  foo bar foo', 'bar', '', 'x alpha y beta z', 'gamma foo  bar'])
call cursor(5, 7)
let v:errmsg = ''
silent! normal! 3N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', '', 'bar'])
call cursor(3, 2)
let @/ = 'foo'
let v:errmsg = ''
echo searchpos('alpha', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('beta', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['last foo line', 'x alpha y beta z', '  foo bar foo', 'bar', 'beta alpha'])
call cursor(4, 1)
let @/ = 'foo'
let v:errmsg = ''
silent! execute "normal! dgN\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! /o\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['alpha beta gamma', 'x alpha y beta z', 'bar', 'last foo line', '  foo bar foo', '', 'gamma foo  bar'])
call cursor(5, 4)
let v:errmsg = ''
silent! execute "normal! 2?gamma?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/zzz/+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('alpha', '')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('o', 'w')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'beta alpha', 'gamma foo  bar', 'last foo line', 'bar', 'x alpha y beta z', '  foo bar foo'])
call cursor(5, 2)
let v:errmsg = ''
silent! execute "normal! vcgnX\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '\/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'alpha beta gamma', '', 'gamma foo  bar', 'x alpha y beta z', 'last foo line'])
call cursor(1, 5)
let v:errmsg = ''
silent! execute '?beta?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['gamma foo  bar', 'last foo line', 'x alpha y beta z', 'alpha beta gamma'])
call cursor(4, 6)
let v:errmsg = ''
silent! execute "normal! d/beta/;?beta\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! 2/foo/e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?bar?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['beta alpha', 'gamma foo  bar', 'last foo line', '', '  foo bar foo', 'bar', 'alpha beta gamma', 'x alpha y beta z'])
call cursor(1, 6)
let @/ = 'beta'
let v:errmsg = ''
silent! execute "normal! d/^b\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo searchpos('alpha', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! y/gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute '?^b?d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['  foo bar foo', 'gamma foo  bar', 'alpha beta gamma', 'beta alpha', 'bar'])
call cursor(2, 6)
let v:errmsg = ''
silent! execute '/alpha/d'
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount()))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo sort(items(searchcount({'pattern': 'o', 'maxcount': 2})))
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0
call setline(1, ['beta alpha', 'x alpha y beta z', 'alpha beta gamma', '', '  foo bar foo'])
call cursor(5, 9)
let v:errmsg = ''
silent! execute "normal! vlgngn\<Esc>"
echo mode() getpos('v') getpos('.')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
echo search('beta', 'b')
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! execute "normal! ?bar?+1\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['last foo line', '', 'alpha beta gamma', 'x alpha y beta z'])
call cursor(3, 10)
let v:errmsg = ''
silent! execute "normal! d?foo?e\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['bar', 'last foo line', '  foo bar foo', 'alpha beta gamma', 'x alpha y beta z', 'gamma foo  bar'])
call cursor(2, 2)
let v:errmsg = ''
silent! execute "normal! ?^b?;?gamma\<CR>"
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
"---
set report=0 nowrapscan
call setline(1, ['', 'bar', 'alpha beta gamma', 'x alpha y beta z', '  foo bar foo', 'gamma foo  bar', 'beta alpha', 'last foo line'])
call cursor(8, 8)
let v:errmsg = ''
silent! normal! 3N
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
let v:errmsg = ''
silent! normal! 3n
echo line('.') col('.') string(substitute(@/, '\\[<>b]', '|', 'g')) string(substitute(v:errmsg, '\\[<>b]', '|', 'g')) string(getline(1, '$'))
