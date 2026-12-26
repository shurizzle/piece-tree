set report=0
call setline(1, ['  foo bar foo', 'beta alpha', 'alpha beta gamma', ''])
call cursor(4, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2/o/s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'x alpha y beta z', '', 'beta alpha', '  foo bar foo', 'gamma foo  bar', 'bar'])
call cursor(3, 1)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2c?alpha?+1;//+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', '  foo bar foo', 'bar', 'last foo line'])
call cursor(4, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c?^b?e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'x alpha y beta z', 'beta alpha', 'gamma foo  bar', ''])
call cursor(5, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?bar?+;?foo?s+1;?r$?+1;/zzz/e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', '', 'bar', 'alpha beta gamma', 'last foo line', 'gamma foo  bar'])
call cursor(3, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?bar?;/zzz/e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'last foo line', 'gamma foo  bar', 'beta alpha', '', '  foo bar foo'])
call cursor(6, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/zzz/s-2;/a/-1;/o/b+2;?alpha?+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', '', 'gamma foo  bar', 'alpha beta gamma', '  foo bar foo', 'beta alpha', 'bar'])
call cursor(5, 10)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?alpha?b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', '  foo bar foo', 'beta alpha'])
call cursor(1, 10)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /zzz/e;?gamma?b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', '', 'last foo line', 'alpha beta gamma', 'gamma foo  bar', '  foo bar foo', 'beta alpha', 'bar'])
call cursor(7, 4)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /alpha/s-2;x/+;?bar?2;?r$?\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'bar', 'last foo line', '', 'alpha beta gamma', 'beta alpha', '  foo bar foo'])
call cursor(2, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?gamma?+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'gamma foo  bar', 'beta alpha', '  foo bar foo'])
call cursor(1, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2/^b/-1;/a/\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'gamma foo  bar', '  foo bar foo', '', 'alpha beta gamma', 'beta alpha', 'x alpha y beta z', 'bar'])
call cursor(8, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?bar?e2;?al?-;/bar/e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'last foo line', '', 'gamma foo  bar', 'beta alpha', 'x alpha y beta z', 'bar', 'alpha beta gamma'])
call cursor(2, 1)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /al/+1;?a?\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', '  foo bar foo', 'gamma foo  bar', 'x alpha y beta z', 'alpha beta gamma', 'last foo line', ''])
call cursor(4, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /al/-1;?zzz?e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'beta alpha', 'last foo line', 'x alpha y beta z', 'alpha beta gamma', 'bar', 'gamma foo  bar'])
call cursor(1, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/beta/e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', '  foo bar foo', 'gamma foo  bar'])
call cursor(2, 3)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/o/-;?^b?b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'bar', 'x alpha y beta z', 'beta alpha', 'alpha beta gamma'])
call cursor(1, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d?a?s-2;/a/-1;?bar?-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'x alpha y beta z', 'beta alpha', 'last foo line', '  foo bar foo', 'gamma foo  bar', 'alpha beta gamma'])
call cursor(3, 4)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?r$?-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', '  foo bar foo', '', 'beta alpha', 'alpha beta gamma', 'last foo line', 'bar', 'gamma foo  bar'])
call cursor(5, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /bar/s-2;/beta/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'x alpha y beta z', 'bar'])
call cursor(2, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /zzz/2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'last foo line', '  foo bar foo', 'x alpha y beta z'])
call cursor(3, 5)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/^b/;?al?-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', '  foo bar foo', 'beta alpha', 'bar', 'last foo line', 'alpha beta gamma', 'x alpha y beta z', 'gamma foo  bar'])
call cursor(2, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?o?e2;??;?alpha?;?al?e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'last foo line', 'beta alpha', ''])
call cursor(4, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /zzz/s+1;?r$?+;//2;?^b?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'x alpha y beta z', '  foo bar foo', 'alpha beta gamma', 'bar'])
call cursor(5, 6)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?a?+;?beta?-1;?gamma?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', '', 'x alpha y beta z', 'last foo line'])
call cursor(3, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /r$/\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'last foo line', 'gamma foo  bar'])
call cursor(3, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d/foo/s+1;??;?o?;?o?+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', 'gamma foo  bar', '', 'bar', 'x alpha y beta z', 'beta alpha'])
call cursor(7, 5)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /al/-;??-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', '', 'last foo line', 'alpha beta gamma'])
call cursor(2, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /beta/-1;/r$/-;/a/-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'gamma foo  bar', 'x alpha y beta z', 'beta alpha', 'bar'])
call cursor(1, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?o?s+1;?o?s-2;/gamma/2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'bar', 'gamma foo  bar', 'x alpha y beta z', 'last foo line', 'beta alpha', '  foo bar foo'])
call cursor(6, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/o/-1;?a?-1;/^b/e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'x alpha y beta z', 'alpha beta gamma', '', '  foo bar foo', 'beta alpha', 'bar', 'last foo line'])
call cursor(3, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/o/2;?gamma?b+2;/alpha/e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'x alpha y beta z', 'gamma foo  bar', '', 'alpha beta gamma', 'bar', 'last foo line'])
call cursor(6, 8)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/gamma/+1;/a/;/zzz/2;?zzz?+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'bar', 'x alpha y beta z'])
call cursor(3, 9)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?gamma?-1;?gamma?-1;/alpha/-1;?o?-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', '  foo bar foo', 'alpha beta gamma', 'last foo line'])
call cursor(4, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y/foo/-;//s+1;?bar\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'alpha beta gamma', 'last foo line', '  foo bar foo', '', 'bar', 'beta alpha', 'x alpha y beta z'])
call cursor(3, 1)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2c/zzz/e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'beta alpha', 'x alpha y beta z', 'last foo line', 'alpha beta gamma', 'gamma foo  bar', '', '  foo bar foo'])
call cursor(4, 7)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?gamma?b+2;?^b?e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'gamma foo  bar', 'alpha beta gamma', '  foo bar foo', 'x alpha y beta z'])
call cursor(1, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y?gamma?s-2;/r$/-;xr$/+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'beta alpha', '  foo bar foo'])
call cursor(1, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?alpha?+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'beta alpha', 'bar', ''])
call cursor(1, 4)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d?a?2;?r$?2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'alpha beta gamma', 'gamma foo  bar', 'x alpha y beta z'])
call cursor(2, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y/bar/+;?beta?+;?^b?-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', '  foo bar foo', 'alpha beta gamma'])
call cursor(1, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c?beta?e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'gamma foo  bar', 'beta alpha', 'alpha beta gamma', 'x alpha y beta z', 'last foo line', ''])
call cursor(5, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2/^b/+1;?a?;aalpha?+;?foo?e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'last foo line', 'x alpha y beta z', 'beta alpha', 'alpha beta gamma', 'bar'])
call cursor(2, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y??;//+1;/gamma/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'beta alpha', 'bar', 'gamma foo  bar'])
call cursor(3, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /r$/+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'beta alpha', 'bar', 'x alpha y beta z', 'gamma foo  bar'])
call cursor(3, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/a/-;??e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'beta alpha', 'x alpha y beta z', '', 'alpha beta gamma', 'last foo line'])
call cursor(1, 3)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?r$?s+1;?al?s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'alpha beta gamma', '  foo bar foo', 'bar', 'x alpha y beta z', 'gamma foo  bar', 'last foo line'])
call cursor(1, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/beta/e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'x alpha y beta z', 'gamma foo  bar', 'last foo line', 'alpha beta gamma'])
call cursor(1, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/a/b+2;?bar?-1;?bar?s-2;?zzz?e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'last foo line', 'beta alpha', '', 'bar', 'alpha beta gamma'])
call cursor(6, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y?zzz?-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'alpha beta gamma', 'beta alpha', '', 'bar', 'gamma foo  bar', '  foo bar foo'])
call cursor(6, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?o?+1;?al?b+2;??-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'bar', 'x alpha y beta z', 'alpha beta gamma'])
call cursor(4, 10)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?beta?e2;//e-1;??-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', '', 'alpha beta gamma', 'bar', 'beta alpha'])
call cursor(2, 7)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?gamma?s-2;?gamma?+;?o?s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'x alpha y beta z', 'bar', 'last foo line', 'gamma foo  bar', 'alpha beta gamma'])
call cursor(1, 3)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /foo/b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'x alpha y beta z', 'bar'])
call cursor(1, 1)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /r$/;?^b?;?foo?b+2;/r$/2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'alpha beta gamma', 'x alpha y beta z'])
call cursor(2, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y??;/^b/+1;?zzz?b+2;/al/s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma', 'x alpha y beta z', 'beta alpha', 'gamma foo  bar', 'last foo line'])
call cursor(5, 8)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/bar/s-2;/bar/s-2;/al/+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'beta alpha', 'bar', ''])
call cursor(3, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?a?e;/al/+;?alpha?+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'x alpha y beta z', '  foo bar foo', 'bar', ''])
call cursor(4, 6)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! c?zzz?+;/r$/\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', '', 'beta alpha', 'alpha beta gamma'])
call cursor(1, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /r$/2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'bar', 'x alpha y beta z', 'last foo line', ''])
call cursor(1, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /r$/-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'alpha beta gamma', 'last foo line'])
call cursor(3, 2)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?beta?e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'bar', 'last foo line', '  foo bar foo', 'alpha beta gamma', 'beta alpha'])
call cursor(3, 5)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/gamma/s-2;/al/+;?zzz?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'x alpha y beta z', 'beta alpha', 'gamma foo  bar', '  foo bar foo'])
call cursor(1, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/gamma/+1;/gamma/+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', '  foo bar foo', '', 'alpha beta gamma', 'beta alpha'])
call cursor(1, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2c/foo/;/bar/b+2;?gamma?e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'bar', '', 'x alpha y beta z'])
call cursor(1, 10)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/^b/+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'alpha beta gamma', ''])
call cursor(3, 7)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?beta?b+2;/^b/;/al/e;?al?2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'last foo line', 'x alpha y beta z', '  foo bar foo', 'gamma foo  bar'])
call cursor(1, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/a/s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'beta alpha', 'bar', 'alpha beta gamma', '', '  foo bar foo', 'last foo line', 'gamma foo  bar'])
call cursor(5, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /r$/;/r$/b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'gamma foo  bar', 'alpha beta gamma', '', 'bar'])
call cursor(4, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /a/2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'x alpha y beta z', '', 'beta alpha'])
call cursor(4, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?foo?e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', '', 'alpha beta gamma'])
call cursor(1, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?foo?+1;/alpha/b+2;?^b?+;/o\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', '  foo bar foo', 'x alpha y beta z', 'bar'])
call cursor(3, 4)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/bar/s-2;/zzz/+;/^b/-1;/\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'alpha beta gamma', 'gamma foo  bar'])
call cursor(1, 8)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/gamma/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'gamma foo  bar', '  foo bar foo', 'last foo line', 'bar', ''])
call cursor(6, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2c?o?-;/gamma/s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'bar', 'beta alpha', '  foo bar foo'])
call cursor(1, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /a/s-2;?alpha?e;/bar/e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'gamma foo  bar', 'bar'])
call cursor(3, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?r$?;/alpha/;?r$?e;/zzz\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'bar', '  foo bar foo', '', 'last foo line', 'gamma foo  bar'])
call cursor(2, 4)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?zzz?e2;??;?al?-1;//e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'bar', 'beta alpha', '  foo bar foo', 'gamma foo  bar', 'x alpha y beta z', 'last foo line'])
call cursor(1, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2/^b/e+1;?zzz?e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'x alpha y beta z', 'alpha beta gamma', 'last foo line', '  foo bar foo', 'beta alpha', '', 'bar'])
call cursor(4, 5)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/o/s-2;?r$?+1;/alpha/b+2;/^b/+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'alpha beta gamma', 'last foo line', 'x alpha y beta z', 'bar'])
call cursor(4, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /bar/s+1;/alpha/b+2;/foo/e;?al?+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'alpha beta gamma', ''])
call cursor(3, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?alpha?+1;aal?+;?al?-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'alpha beta gamma', 'bar', 'beta alpha', '', '  foo bar foo', 'last foo line'])
call cursor(5, 10)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /zzz/;??2;//s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', 'beta alpha', 'x alpha y beta z', 'last foo line', 'bar', 'gamma foo  bar'])
call cursor(5, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?al?s+1;/r$/e+1;?o?+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma', 'x alpha y beta z', 'bar', 'beta alpha'])
call cursor(4, 2)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /^b/b+2;/gamma/-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'gamma foo  bar', 'beta alpha', 'x alpha y beta z'])
call cursor(3, 9)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?o?+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'x alpha y beta z', 'gamma foo  bar', 'last foo line'])
call cursor(4, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/foo/-1;//e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', '', 'beta alpha'])
call cursor(3, 6)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /gamma/+1;xzzz/e2; bar/e+1;??+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', '', 'bar', 'alpha beta gamma', '  foo bar foo'])
call cursor(5, 3)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ??;/al/2;?al?s+1;?o?e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'last foo line', 'gamma foo  bar', 'x alpha y beta z', '', 'beta alpha', '  foo bar foo', 'alpha beta gamma'])
call cursor(3, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?gamma?;//s+1;/bar/+;?^b?2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'bar', '', 'alpha beta gamma'])
call cursor(1, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /o/;?al?-;/beta/s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'bar', 'x alpha y beta z'])
call cursor(2, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/^b/-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'beta alpha', 'last foo line', '', 'gamma foo  bar', 'bar', '  foo bar foo', 'alpha beta gamma'])
call cursor(4, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /^b/s-2;?foo?+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'alpha beta gamma', 'bar', 'beta alpha', ''])
call cursor(4, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y/a/-;?al?;?r$?e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', 'beta alpha', 'bar', '', 'gamma foo  bar'])
call cursor(5, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?alpha?;/alpha/;xo/+;/alpha\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'gamma foo  bar', 'bar', 'last foo line', '  foo bar foo'])
call cursor(4, 4)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/alpha/+1;ao?\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'last foo line', 'bar', 'x alpha y beta z'])
call cursor(2, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/foo\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'alpha beta gamma', 'x alpha y beta z', 'beta alpha'])
call cursor(3, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c?foo?;/^b/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'last foo line', 'x alpha y beta z'])
call cursor(1, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c?gamma?-;/a/b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'bar', 'x alpha y beta z', '', 'alpha beta gamma', '  foo bar foo', 'gamma foo  bar', 'beta alpha'])
call cursor(6, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/gamma/+1;?a?-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', '', 'beta alpha', 'x alpha y beta z', 'gamma foo  bar'])
call cursor(4, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?gamma?-1;/^b/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', '', 'x alpha y beta z', '  foo bar foo'])
call cursor(2, 3)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /gamma/e2;?o?e;?beta?e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'alpha beta gamma', 'bar', '  foo bar foo'])
call cursor(4, 9)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/a/-;?beta?s-2;/al/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', 'beta alpha', 'x alpha y beta z'])
call cursor(4, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/al/;/foo/e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', '  foo bar foo', 'last foo line', 'x alpha y beta z', 'alpha beta gamma'])
call cursor(3, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?zzz?e2;?beta?e-1;/foo/e;aa/e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'alpha beta gamma', 'gamma foo  bar'])
call cursor(1, 4)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?a?b+2;/a/b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', '  foo bar foo', '', 'alpha beta gamma', 'beta alpha', 'bar', 'last foo line'])
call cursor(5, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/beta/;xa?s+1;?gamma?b+2;?gamma?e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'alpha beta gamma', 'last foo line', '', 'bar', 'beta alpha', 'x alpha y beta z', '  foo bar foo'])
call cursor(6, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?foo?s+1;/zzz/+;//e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'alpha beta gamma', 'x alpha y beta z', '  foo bar foo', 'last foo line', 'beta alpha'])
call cursor(1, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?foo?-1;?o?+1;?al?s+1;/a/e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', '  foo bar foo', 'x alpha y beta z', 'gamma foo  bar', 'beta alpha'])
call cursor(1, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ??e2;/al/s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', '', 'alpha beta gamma', 'gamma foo  bar'])
call cursor(2, 10)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2/a/e-1;/a/e;/^b/-1;?^b?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'gamma foo  bar', 'last foo line', 'beta alpha', '  foo bar foo', 'x alpha y beta z'])
call cursor(5, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/alpha/s+1;/^b/2;//b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'beta alpha', '  foo bar foo', 'alpha beta gamma', 'gamma foo  bar', 'last foo line', ''])
call cursor(1, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d??+1;/al/b+2;?a?-;/gamma/e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', 'x alpha y beta z'])
call cursor(1, 9)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?alpha?+;?o?b+2;?foo?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'gamma foo  bar', 'x alpha y beta z', '', '  foo bar foo', 'bar', 'alpha beta gamma'])
call cursor(3, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2c/foo/;//e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'beta alpha', '', 'alpha beta gamma', 'bar'])
call cursor(4, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?foo?;?foo?b+2;/zzz/s+1;??2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'bar', 'gamma foo  bar', 'beta alpha', '', '  foo bar foo', 'last foo line'])
call cursor(6, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/bar/-1;/a/-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', '', 'alpha beta gamma'])
call cursor(2, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?a?s-2;?foo?\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', '  foo bar foo', 'alpha beta gamma', 'gamma foo  bar', 'beta alpha'])
call cursor(4, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?a\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'gamma foo  bar', 'x alpha y beta z', 'bar'])
call cursor(3, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?foo?e;/foo/;?foo?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'gamma foo  bar', 'bar', 'beta alpha'])
call cursor(2, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c//-1; beta?e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'gamma foo  bar', '  foo bar foo', 'x alpha y beta z', 'beta alpha', '', 'alpha beta gamma'])
call cursor(3, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y??+;/alpha/+; bar?;/beta/e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'alpha beta gamma', '', 'gamma foo  bar', 'bar', 'beta alpha'])
call cursor(3, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d?a?+1;/foo/;//-;?alpha?e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'bar', '', 'beta alpha', 'x alpha y beta z', 'last foo line', 'gamma foo  bar'])
call cursor(6, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?^b?+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'beta alpha', 'bar', '  foo bar foo', 'x alpha y beta z'])
call cursor(4, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?alpha?b+2;/al/s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'gamma foo  bar', 'last foo line'])
call cursor(3, 2)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d?^b?s+1;?bar?-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'alpha beta gamma', 'last foo line', 'beta alpha', 'bar', '', 'gamma foo  bar'])
call cursor(6, 10)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/al\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', '', 'x alpha y beta z', 'alpha beta gamma', 'bar', '  foo bar foo', 'beta alpha'])
call cursor(4, 4)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?zzz?e;?al?-1;/r$/s-2;?zzz?-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'last foo line', 'x alpha y beta z', '  foo bar foo', 'beta alpha', 'alpha beta gamma'])
call cursor(1, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /zzz/e-1;/foo/b+2;/^b/-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', '  foo bar foo', 'bar', 'alpha beta gamma', 'last foo line'])
call cursor(3, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c?gamma?+;/beta/;?r$?+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'alpha beta gamma', 'gamma foo  bar', '', 'beta alpha', 'x alpha y beta z', 'last foo line', '  foo bar foo'])
call cursor(3, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /foo/+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'last foo line', '  foo bar foo', 'alpha beta gamma'])
call cursor(3, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /al/e-1;/alpha/s-2;?o?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', '  foo bar foo', 'x alpha y beta z'])
call cursor(1, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?foo?-;/alpha/s+1;/a/e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'beta alpha', '  foo bar foo', 'gamma foo  bar'])
call cursor(4, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /^b/e-1;/^b/2;?o?b+2;//2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'x alpha y beta z', 'bar'])
call cursor(2, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/al/;/^b/2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', '', 'gamma foo  bar', 'bar', 'alpha beta gamma', 'beta alpha', '  foo bar foo'])
call cursor(7, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y/o/2;/gamma/b+2;?beta?s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'x alpha y beta z', 'last foo line', 'alpha beta gamma'])
call cursor(1, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /o/+; ^b?e;?bar?+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'bar', 'alpha beta gamma'])
call cursor(2, 10)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?alpha?s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma', 'last foo line'])
call cursor(3, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /foo/2;?bar?s+1;/r$/-;/gamma/e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'bar', 'beta alpha', 'gamma foo  bar', 'alpha beta gamma', 'last foo line', '  foo bar foo'])
call cursor(3, 4)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/bar/e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'beta alpha', '', 'bar'])
call cursor(2, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?^b?2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'beta alpha', 'alpha beta gamma', 'x alpha y beta z', 'gamma foo  bar'])
call cursor(2, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?o?+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'alpha beta gamma', '  foo bar foo'])
call cursor(2, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?gamma?e-1;xr$/-;xa?b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'alpha beta gamma', '  foo bar foo', 'last foo line', 'x alpha y beta z', 'bar', 'beta alpha', ''])
call cursor(1, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2/zzz/;/alpha/e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'gamma foo  bar', 'alpha beta gamma', 'last foo line'])
call cursor(3, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?o?s-2;?foo?-;?foo?-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'gamma foo  bar', 'bar', 'beta alpha'])
call cursor(2, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y/beta/-;/o/+1;?al?;/^b/s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'gamma foo  bar', 'beta alpha', '  foo bar foo', 'last foo line'])
call cursor(2, 2)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /foo/-;/alpha/+;?foo?e2;/r$\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'bar', '  foo bar foo', 'alpha beta gamma', 'x alpha y beta z', '', 'beta alpha', 'gamma foo  bar'])
call cursor(6, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/a/s-2;/al/;/al/2;?o?-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', '', 'bar', '  foo bar foo', 'x alpha y beta z'])
call cursor(3, 9)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /al/e;?^b?b+2;/o\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'beta alpha', 'last foo line', 'alpha beta gamma', 'gamma foo  bar'])
call cursor(3, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! //s+1;??e2;?beta?-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'x alpha y beta z', 'alpha beta gamma', 'last foo line', 'gamma foo  bar', 'bar'])
call cursor(1, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?a?s+1; bar/s-2;/bar/\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'alpha beta gamma', '', 'gamma foo  bar'])
call cursor(2, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2/alpha/-1;?zzz?s-2;?al?\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', '  foo bar foo', '', 'bar', 'gamma foo  bar', 'x alpha y beta z', 'beta alpha', 'alpha beta gamma'])
call cursor(5, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?bar?s+1;/r$/;?o?e;?al?e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', '', 'bar', 'last foo line', 'gamma foo  bar'])
call cursor(1, 7)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2/alpha/e-1;/^b/2;//;?o?2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'alpha beta gamma', '  foo bar foo', '', 'beta alpha', 'x alpha y beta z'])
call cursor(4, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /a/s-2;/a/-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'last foo line', 'x alpha y beta z', 'alpha beta gamma'])
call cursor(2, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /gamma/e;/o/b+2;?alpha?+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'beta alpha', '  foo bar foo'])
call cursor(1, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y?a?b+2;?al?;/zzz/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'alpha beta gamma', 'last foo line', 'x alpha y beta z', 'gamma foo  bar', ''])
call cursor(3, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?o?;?beta?+;?al\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'beta alpha', 'last foo line', 'bar', '', '  foo bar foo'])
call cursor(5, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?r$?b+2;/^b/; al/s-2;?^b?\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'bar', 'x alpha y beta z', '  foo bar foo', ''])
call cursor(3, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y?al?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', '  foo bar foo', '', 'bar'])
call cursor(2, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d//+;/^b/2;?beta?;/beta/b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', '  foo bar foo', 'last foo line', 'alpha beta gamma'])
call cursor(2, 2)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /o/e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma', '', 'gamma foo  bar', 'bar'])
call cursor(2, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y/al/2;/beta/2;/al/e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'alpha beta gamma', 'last foo line'])
call cursor(3, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d?beta?-;/r$/-;/^b/\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'alpha beta gamma', '', '  foo bar foo', 'beta alpha', 'last foo line', 'gamma foo  bar', 'x alpha y beta z'])
call cursor(4, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /^b/e2;?foo?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', '', 'gamma foo  bar', 'last foo line', 'alpha beta gamma', '  foo bar foo', 'bar', 'beta alpha'])
call cursor(6, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2/gamma/e2;/zzz/e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'alpha beta gamma', 'gamma foo  bar', 'beta alpha', 'last foo line', ''])
call cursor(1, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /bar/e-1;?a?s+1;?foo?;//-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'beta alpha', 'bar', '  foo bar foo', 'gamma foo  bar', '', 'x alpha y beta z'])
call cursor(1, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?o?s+1;?o?s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', '', 'bar', 'beta alpha', 'x alpha y beta z', 'last foo line', 'alpha beta gamma'])
call cursor(7, 7)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?al?+1;/bar/-;?o?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'bar', '', '  foo bar foo', 'gamma foo  bar', 'x alpha y beta z', 'beta alpha'])
call cursor(4, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/gamma/+1;/gamma/-;/r$/+1;?o?s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', '  foo bar foo', 'beta alpha', 'alpha beta gamma', 'bar', '', 'last foo line'])
call cursor(4, 5)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?o?2;??+;/o/\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'alpha beta gamma', 'gamma foo  bar', 'beta alpha'])
call cursor(1, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?bar?-1;?^b?e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma', 'beta alpha', 'last foo line', '', 'gamma foo  bar', 'x alpha y beta z'])
call cursor(7, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/foo/;/zzz/2;/o/;/al/-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'gamma foo  bar', 'last foo line', 'alpha beta gamma', 'beta alpha', 'bar'])
call cursor(4, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/o/2;?alpha?;?foo?-1;?^b?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'beta alpha', 'alpha beta gamma', '', 'bar'])
call cursor(3, 9)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?^b?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'beta alpha', 'bar', 'gamma foo  bar', 'x alpha y beta z'])
call cursor(1, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?r$\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'bar', 'gamma foo  bar', '  foo bar foo', 'alpha beta gamma', 'beta alpha', 'x alpha y beta z'])
call cursor(6, 7)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/r$/+1;?bar?2;?^b?+;?^b?e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'last foo line', '  foo bar foo', 'gamma foo  bar', 'alpha beta gamma', 'bar', 'beta alpha'])
call cursor(3, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/bar/s-2;?r$?e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', 'bar', '  foo bar foo', '', 'gamma foo  bar'])
call cursor(3, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?gamma?b+2;/a/e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'bar', 'beta alpha', 'last foo line', '', 'gamma foo  bar'])
call cursor(4, 5)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d/o/-;?^b?b+2;/o/;/foo/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'gamma foo  bar', '', 'bar', 'alpha beta gamma'])
call cursor(4, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c//s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', '  foo bar foo', 'gamma foo  bar', 'alpha beta gamma'])
call cursor(3, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y/foo/;/foo/;?zzz?;/bar\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', '  foo bar foo', 'alpha beta gamma', 'last foo line', '', 'gamma foo  bar', 'x alpha y beta z', 'bar'])
call cursor(4, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2/al/;?beta?2;/bar/-1;/beta/-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'alpha beta gamma', 'beta alpha', 'gamma foo  bar', 'bar', 'last foo line', '  foo bar foo'])
call cursor(4, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/^b/s-2;?r$?+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'bar', 'gamma foo  bar', '  foo bar foo', 'alpha beta gamma', ''])
call cursor(3, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ??e+1;?al?e+1;/gamma\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'last foo line', 'bar'])
call cursor(3, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?bar?2;/gamma/-1;//s+1;?beta?e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'x alpha y beta z', '', '  foo bar foo', 'bar', 'beta alpha', 'gamma foo  bar'])
call cursor(4, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d?bar?+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', 'x alpha y beta z'])
call cursor(1, 6)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?foo?e-1;?zzz?\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'beta alpha', '  foo bar foo', 'alpha beta gamma', '', 'gamma foo  bar'])
call cursor(4, 4)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y?al?-;/bar/;/al/s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', '', 'gamma foo  bar'])
call cursor(1, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/^b/s+1;?bar?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'last foo line', '', 'beta alpha', 'alpha beta gamma', 'bar'])
call cursor(2, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d/gamma/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'x alpha y beta z', 'last foo line', '  foo bar foo'])
call cursor(3, 6)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! y//s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'beta alpha', 'gamma foo  bar', 'x alpha y beta z', 'last foo line', 'bar', '', '  foo bar foo'])
call cursor(3, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?gamma?+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', '  foo bar foo', 'gamma foo  bar', 'x alpha y beta z', 'bar', 'beta alpha'])
call cursor(3, 1)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?al?e2;/zzz/e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', '  foo bar foo', 'gamma foo  bar', 'beta alpha'])
call cursor(2, 3)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /a\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'bar', '', 'x alpha y beta z', 'gamma foo  bar', '  foo bar foo', 'last foo line', 'beta alpha'])
call cursor(7, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?gamma?;?alpha?b+2;/beta/-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', 'x alpha y beta z', '  foo bar foo', 'gamma foo  bar', 'beta alpha'])
call cursor(4, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/bar/;?beta?;/zzz/+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', '', 'gamma foo  bar', 'beta alpha', 'bar', 'alpha beta gamma'])
call cursor(5, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/o/;/gamma/s+1;?al?s+1;?al?2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'bar', 'beta alpha'])
call cursor(3, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /bar/e-1;?r$?e;/zzz/-1;/al/e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'beta alpha', 'x alpha y beta z'])
call cursor(3, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d?alpha?b+2;?^b?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', '  foo bar foo', 'x alpha y beta z'])
call cursor(3, 9)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /^b/e+1;xbar/+;?foo?-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', 'gamma foo  bar', 'x alpha y beta z'])
call cursor(1, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/gamma/e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'bar', '  foo bar foo', 'alpha beta gamma', 'beta alpha'])
call cursor(4, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2/^b/2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'beta alpha', 'x alpha y beta z', '', 'last foo line'])
call cursor(4, 8)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2/bar\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'alpha beta gamma', '  foo bar foo', 'beta alpha'])
call cursor(2, 5)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d?beta?+;/gamma/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', '  foo bar foo', 'x alpha y beta z', 'beta alpha', '', 'alpha beta gamma', 'last foo line'])
call cursor(4, 8)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! d//s+1;/^b/2;//s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'alpha beta gamma', 'x alpha y beta z', '  foo bar foo'])
call cursor(4, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /al/-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'x alpha y beta z', 'beta alpha', 'last foo line'])
call cursor(4, 3)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2c?a?-;??-1;?r$?-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'beta alpha', '', 'alpha beta gamma', 'bar', '  foo bar foo'])
call cursor(4, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /foo/e-1;/alpha/2;?foo?\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'bar', '  foo bar foo', 'beta alpha', '', 'x alpha y beta z'])
call cursor(1, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/r$/+;?r$?+;/foo/+1;?beta?\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'alpha beta gamma', 'beta alpha', '', 'last foo line'])
call cursor(3, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /gamma/+1;?beta?+;/foo/s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'last foo line', '', '  foo bar foo', 'beta alpha'])
call cursor(1, 5)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?zzz?s-2;/al/-1;/beta/b+2;/alpha/e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'last foo line', 'gamma foo  bar', 'beta alpha', '  foo bar foo', 'alpha beta gamma'])
call cursor(2, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d?zzz?+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma', '', 'bar', 'beta alpha'])
call cursor(2, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /al/s+1;/a/-;/gamma/+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', '', 'gamma foo  bar', 'last foo line', 'x alpha y beta z', 'bar', 'beta alpha'])
call cursor(5, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /gamma/e;/foo/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'last foo line', '  foo bar foo', 'alpha beta gamma'])
call cursor(4, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d?gamma?b+2;/bar/s-2;/gamma/-1;/foo/s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'beta alpha', 'x alpha y beta z', '  foo bar foo', 'gamma foo  bar', ''])
call cursor(5, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?r$?+;/al/s-2;/alpha/2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'last foo line', 'bar'])
call cursor(3, 5)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?r$?e;?beta?s-2;?zzz\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', '', 'gamma foo  bar', 'last foo line', 'bar', 'beta alpha', 'x alpha y beta z'])
call cursor(8, 9)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?alpha?e-1;/alpha/-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', '  foo bar foo', 'beta alpha', 'bar'])
call cursor(2, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?foo?e-1;/bar/e;/al/b+2;xal/s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'bar', 'alpha beta gamma', 'x alpha y beta z', 'last foo line', 'gamma foo  bar', '  foo bar foo', ''])
call cursor(3, 5)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?o?2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', ''])
call cursor(2, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?bar?b+2;/zzz/2;/^b/+;//e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'last foo line', 'alpha beta gamma'])
call cursor(2, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/o/b+2;?r$?-1;?bar?2;?zzz?-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'last foo line', '', 'bar', 'beta alpha', 'alpha beta gamma', 'x alpha y beta z', 'gamma foo  bar'])
call cursor(4, 7)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! c?bar?-1;?r$?+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'beta alpha', 'x alpha y beta z'])
call cursor(1, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?al?s+1;/foo/e+1;?o?s-2;?beta\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'last foo line', 'gamma foo  bar', 'beta alpha', 'x alpha y beta z', '', '  foo bar foo'])
call cursor(6, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?gamma?e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'beta alpha', 'alpha beta gamma'])
call cursor(2, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?zzz?;?a?e+1;/o/s-2;?foo?\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'bar', '  foo bar foo', '', 'last foo line', 'alpha beta gamma', 'beta alpha', 'x alpha y beta z'])
call cursor(3, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?beta?+;?beta?2;?o?;?gamma?e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', 'gamma foo  bar', 'bar', 'last foo line'])
call cursor(3, 2)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y/beta/s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'last foo line', '', 'x alpha y beta z', 'bar'])
call cursor(3, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/beta/-1;?foo?-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', '', 'alpha beta gamma', 'x alpha y beta z'])
call cursor(3, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?o?b+2;?al?+;?foo?+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'x alpha y beta z', 'last foo line', 'beta alpha', '', 'bar'])
call cursor(4, 10)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?foo?2;?foo?s+1;/al/-1;?o?2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'beta alpha', '  foo bar foo', 'bar', 'alpha beta gamma', 'last foo line'])
call cursor(4, 6)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?o?e-1;?a?e;/beta/;?r$?+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', '', '  foo bar foo', 'alpha beta gamma', 'x alpha y beta z', 'bar'])
call cursor(4, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?o?; a/s-2;?o?s+1;?r$?+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'x alpha y beta z', 'beta alpha', 'alpha beta gamma', 'last foo line'])
call cursor(2, 10)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /o/b+2;?a?e;?o?b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', '', '  foo bar foo', 'gamma foo  bar'])
call cursor(3, 3)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! c?^b?2;/alpha/-1;?r$?2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', '', 'beta alpha', 'last foo line', 'gamma foo  bar', 'alpha beta gamma'])
call cursor(2, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y?^b?+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', '  foo bar foo', 'last foo line', 'alpha beta gamma', 'beta alpha', 'bar'])
call cursor(4, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/zzz/2;/foo/s-2;/o/;?zzz?e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'gamma foo  bar', 'x alpha y beta z', 'last foo line'])
call cursor(1, 2)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2c/o/;?r$?b+2;?o?b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', '', 'gamma foo  bar', 'last foo line', 'x alpha y beta z', 'alpha beta gamma'])
call cursor(3, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /foo/+;aa/;/al/\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'alpha beta gamma', 'x alpha y beta z', '', 'bar', 'gamma foo  bar', 'beta alpha'])
call cursor(2, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?al?e;/foo/-1;/bar\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'gamma foo  bar', '', 'beta alpha'])
call cursor(4, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?al?;?zzz?e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'beta alpha', '  foo bar foo', 'gamma foo  bar'])
call cursor(4, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c?^b?+;/o/b+2;?r$?+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', '', 'gamma foo  bar', 'alpha beta gamma', 'x alpha y beta z', '  foo bar foo'])
call cursor(3, 4)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2/bar/e;?beta?e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'last foo line', '', 'beta alpha', '  foo bar foo', 'alpha beta gamma', 'bar', 'x alpha y beta z'])
call cursor(8, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?gamma?b+2;/foo/e-1;/foo/s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'x alpha y beta z', '  foo bar foo', '', 'bar', 'beta alpha', 'alpha beta gamma', 'last foo line'])
call cursor(6, 4)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?foo?s+1;?alpha?e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', '  foo bar foo', 'x alpha y beta z', 'alpha beta gamma'])
call cursor(1, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c?beta?-1;/foo/\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'beta alpha', 'alpha beta gamma', ''])
call cursor(3, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d//+1;?r$?e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'x alpha y beta z', '', 'beta alpha'])
call cursor(1, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?foo?;xalpha/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'x alpha y beta z', 'last foo line', 'gamma foo  bar', ''])
call cursor(3, 10)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?a?e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', '', 'beta alpha', 'gamma foo  bar', 'alpha beta gamma', 'bar'])
call cursor(2, 2)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?al?s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'last foo line', 'x alpha y beta z', 'beta alpha'])
call cursor(1, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /beta/s-2;/al/e+1;?zzz?+;?beta\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', '', 'x alpha y beta z', 'last foo line', '  foo bar foo'])
call cursor(5, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?alpha?2;?beta?2;/a/b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'gamma foo  bar', 'alpha beta gamma', 'bar', '', 'last foo line', '  foo bar foo', 'beta alpha'])
call cursor(4, 5)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?a?s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'last foo line', '', 'bar'])
call cursor(4, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/foo/s-2;?zzz?s-2;/beta/-;/bar/b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'bar', 'x alpha y beta z', 'beta alpha', 'gamma foo  bar', ''])
call cursor(1, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2c?zzz?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'gamma foo  bar', 'bar', 'alpha beta gamma'])
call cursor(4, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?al?\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'gamma foo  bar', 'x alpha y beta z', 'beta alpha', 'bar'])
call cursor(3, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y/^b/;/foo/-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'alpha beta gamma', '  foo bar foo', '', 'last foo line'])
call cursor(5, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?a?-;??e;?a?\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'bar', 'beta alpha', 'alpha beta gamma', '', '  foo bar foo'])
call cursor(6, 3)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?^b?b+2;?alpha?e;/beta/e+1;?al?e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'beta alpha', 'bar', 'alpha beta gamma', '  foo bar foo', ''])
call cursor(5, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?beta?;/^b/-;/al/-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'beta alpha', 'alpha beta gamma', 'bar'])
call cursor(4, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?bar?+;/zzz/s+1;abar/b+2;/alpha/b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'x alpha y beta z', '', 'alpha beta gamma'])
call cursor(1, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?alpha?-1;?beta?-1;/zzz/+1; r$?+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', '', 'bar'])
call cursor(2, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /bar/s-2;?gamma?e2;/r$/e2;/bar/-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'alpha beta gamma', '', 'bar', 'gamma foo  bar', 'x alpha y beta z', 'beta alpha'])
call cursor(4, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d??-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'gamma foo  bar', 'alpha beta gamma', '  foo bar foo', 'bar'])
call cursor(5, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?o?b+2;??-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'bar', 'x alpha y beta z', 'gamma foo  bar', 'alpha beta gamma'])
call cursor(1, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y/beta/;/r$/s+1;/bar/+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'gamma foo  bar', 'bar', 'alpha beta gamma'])
call cursor(3, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?bar?;?foo?s-2;/gamma/s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'x alpha y beta z', '  foo bar foo', 'bar'])
call cursor(4, 10)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/bar/;/zzz/s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', '  foo bar foo', 'gamma foo  bar', 'last foo line', 'bar', 'beta alpha', 'alpha beta gamma'])
call cursor(4, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! //e+1;/bar/2;/gamma/e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'bar', 'x alpha y beta z', 'beta alpha', '  foo bar foo', '', 'gamma foo  bar', 'alpha beta gamma'])
call cursor(4, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?zzz?e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'gamma foo  bar', 'alpha beta gamma', '', 'last foo line', 'beta alpha'])
call cursor(4, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2/zzz/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'gamma foo  bar', 'x alpha y beta z', 'bar'])
call cursor(4, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/a/s+1;/o/2;/beta/;?^b?e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'last foo line', 'alpha beta gamma', '', 'beta alpha', '  foo bar foo'])
call cursor(4, 7)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /r$/e2;?al?b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'beta alpha', 'x alpha y beta z', 'last foo line', 'bar', 'alpha beta gamma'])
call cursor(4, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c?beta?2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', '  foo bar foo', 'bar', 'last foo line', '', 'gamma foo  bar', 'x alpha y beta z', 'alpha beta gamma'])
call cursor(7, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?bar?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'x alpha y beta z', 'last foo line', '', 'bar', 'alpha beta gamma', 'beta alpha'])
call cursor(7, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d?zzz?;/a\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'last foo line', '', 'x alpha y beta z', '  foo bar foo', 'bar'])
call cursor(2, 10)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! y??+1;?foo?;?beta?e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', '', 'beta alpha', 'gamma foo  bar', '  foo bar foo', 'last foo line', 'bar', 'x alpha y beta z'])
call cursor(5, 9)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! c?alpha?-1;?a?2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'x alpha y beta z', '', 'bar', '  foo bar foo', 'last foo line'])
call cursor(2, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d/a/s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'last foo line', 'gamma foo  bar', '  foo bar foo', 'x alpha y beta z'])
call cursor(4, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?r$?b+2;//e;/foo/e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', '  foo bar foo', 'gamma foo  bar', '', 'alpha beta gamma', 'x alpha y beta z', 'bar'])
call cursor(3, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /foo/\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', 'bar', 'x alpha y beta z'])
call cursor(4, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?beta?e+1;?alpha?\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', '', 'beta alpha', 'x alpha y beta z', 'alpha beta gamma', 'bar', '  foo bar foo', 'last foo line'])
call cursor(5, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?gamma?b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'last foo line', 'alpha beta gamma', 'beta alpha', 'bar', 'x alpha y beta z', 'gamma foo  bar'])
call cursor(4, 6)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?foo?-;/a/-1;/foo/-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'alpha beta gamma', 'beta alpha', 'bar', '', 'gamma foo  bar'])
call cursor(5, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/^b/+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', '  foo bar foo', 'alpha beta gamma', 'gamma foo  bar', 'bar', 'last foo line'])
call cursor(6, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?a?+1;?foo?s-2;/r$/s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'x alpha y beta z', 'last foo line', '  foo bar foo', 'alpha beta gamma', 'beta alpha', 'bar', ''])
call cursor(1, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c?al?+1;/al/+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'alpha beta gamma', 'bar', 'x alpha y beta z', '  foo bar foo'])
call cursor(5, 3)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2c?foo?;/beta/s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', '  foo bar foo', 'bar', 'alpha beta gamma', ''])
call cursor(1, 4)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/al/s-2;//2;/o/+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'bar', 'gamma foo  bar'])
call cursor(3, 7)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d/a/;/o/-1;/a/b+2;?alpha?s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'bar', 'alpha beta gamma', '', '  foo bar foo'])
call cursor(1, 3)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?foo?e;/bar/-;/o/s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'last foo line', 'bar', '  foo bar foo'])
call cursor(4, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/r$/e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'alpha beta gamma', 'last foo line', 'gamma foo  bar', 'bar', 'beta alpha', '  foo bar foo'])
call cursor(6, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?gamma?e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'alpha beta gamma', '  foo bar foo'])
call cursor(1, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?r$?b+2;/^b/2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', '', 'beta alpha'])
call cursor(3, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?al?e-1;//;?gamma?+;?foo?+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'beta alpha', 'bar', '  foo bar foo', 'gamma foo  bar', 'x alpha y beta z', 'last foo line', ''])
call cursor(1, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c?zzz?2;/al/2;//;?foo?-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'gamma foo  bar', '', '  foo bar foo', 'last foo line', 'bar', 'x alpha y beta z'])
call cursor(1, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?gamma\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'gamma foo  bar', 'beta alpha'])
call cursor(3, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y??-;?gamma?-1;?beta?2;a^b?e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'bar', 'beta alpha', 'alpha beta gamma', 'last foo line', '  foo bar foo'])
call cursor(2, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /alpha/2;?a?;?foo?e+1;?o?-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'alpha beta gamma', ''])
call cursor(1, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?alpha?;/alpha/s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'beta alpha', '  foo bar foo', 'x alpha y beta z', '', 'last foo line', 'alpha beta gamma'])
call cursor(6, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?foo?e-1;/al/+1;//-1;/beta/b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'alpha beta gamma', 'x alpha y beta z', 'bar', '', 'gamma foo  bar', 'last foo line'])
call cursor(5, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/gamma/-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'last foo line', 'alpha beta gamma', 'beta alpha', '', 'x alpha y beta z', '  foo bar foo'])
call cursor(2, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/^b/-;/o/;?alpha?;?r$?b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', '', 'alpha beta gamma', 'bar', 'last foo line', 'gamma foo  bar'])
call cursor(4, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/o/;?r$?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', 'beta alpha', 'bar', 'gamma foo  bar', '  foo bar foo'])
call cursor(6, 7)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /zzz/;??e;aal?e-1;/a/e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'alpha beta gamma', '  foo bar foo'])
call cursor(3, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?o?;?alpha?s+1;/bar/e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'bar', '  foo bar foo'])
call cursor(2, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y?zzz?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'gamma foo  bar', 'alpha beta gamma', ''])
call cursor(4, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d/zzz/2;/foo/;/gamma/e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', '', 'gamma foo  bar', '  foo bar foo', 'beta alpha'])
call cursor(2, 5)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /r$/e2;/a/e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'beta alpha', 'x alpha y beta z', 'alpha beta gamma', 'bar', '  foo bar foo', 'last foo line'])
call cursor(7, 1)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?foo?s+1;?o?e2;/^b/s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', '  foo bar foo', 'bar'])
call cursor(1, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?alpha?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma', 'last foo line', 'gamma foo  bar', 'bar', '', 'x alpha y beta z', 'beta alpha'])
call cursor(6, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y?beta?+1;?foo?s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'alpha beta gamma', 'x alpha y beta z', '  foo bar foo', 'last foo line', 'bar', 'gamma foo  bar', ''])
call cursor(3, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /al/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', 'x alpha y beta z', ''])
call cursor(2, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/o/;/o/b+2;/zzz/e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'last foo line', 'alpha beta gamma', 'x alpha y beta z', '  foo bar foo', 'beta alpha'])
call cursor(6, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/zzz/b+2;/foo/s-2;//+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'alpha beta gamma', 'beta alpha', '  foo bar foo'])
call cursor(2, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/al/+1;/bar/;/zzz/e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', '', 'bar', 'gamma foo  bar', 'x alpha y beta z', 'last foo line', 'alpha beta gamma', '  foo bar foo'])
call cursor(1, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/^b/2;?zzz?-;?r$?-;/al/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'bar', 'x alpha y beta z', '', 'last foo line'])
call cursor(2, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/alpha/s-2;?r$?;?^b?b+2;?zzz?e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'last foo line', 'bar'])
call cursor(2, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/gamma/2;?r$?+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'gamma foo  bar', '', 'x alpha y beta z', 'bar'])
call cursor(2, 2)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?o?e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', '  foo bar foo', 'x alpha y beta z', '', 'beta alpha', 'bar'])
call cursor(4, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/o/e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'alpha beta gamma', '  foo bar foo', '', 'last foo line', 'bar', 'beta alpha'])
call cursor(7, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /r$/-;/foo/e;/zzz/e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'bar', ''])
call cursor(1, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /r$/+1;/r$/s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'gamma foo  bar', 'last foo line'])
call cursor(3, 5)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?a?s+1;/gamma/-1;??e+1;??+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'bar', 'last foo line'])
call cursor(2, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c?^b?2;/r$\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'beta alpha', 'gamma foo  bar', 'x alpha y beta z', '  foo bar foo', 'alpha beta gamma'])
call cursor(6, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?r$?+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'gamma foo  bar', '  foo bar foo'])
call cursor(1, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /bar/-;/al/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'x alpha y beta z', '', 'last foo line', 'bar', 'beta alpha', 'gamma foo  bar', '  foo bar foo'])
call cursor(2, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /alpha/b+2;??b+2;?foo?s-2;/zzz/s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'bar', '', '  foo bar foo', 'x alpha y beta z'])
call cursor(2, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?alpha?-1;/^b/-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', 'bar', 'gamma foo  bar', '', 'x alpha y beta z', 'last foo line', 'beta alpha'])
call cursor(3, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?r$?s-2;xbar?s+1;?r$?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', '', 'beta alpha', 'bar', '  foo bar foo', 'x alpha y beta z', 'alpha beta gamma'])
call cursor(7, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2/bar/b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', '', '  foo bar foo'])
call cursor(3, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?^b?e2;?r$\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', 'gamma foo  bar', '', 'beta alpha', 'x alpha y beta z'])
call cursor(1, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c??e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'alpha beta gamma', '  foo bar foo', 'beta alpha', 'last foo line'])
call cursor(5, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y/beta/s-2;?al?+;?r$?+;??b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'gamma foo  bar', 'last foo line', '  foo bar foo'])
call cursor(2, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2c/foo/+1;?foo?+1;/foo/s-2;/o/-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'last foo line', 'bar', '  foo bar foo', 'gamma foo  bar'])
call cursor(4, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/gamma/;/r$/\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', 'x alpha y beta z'])
call cursor(3, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?o?e2;/al/b+2;?^b?e-1;/zzz/-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'alpha beta gamma', 'last foo line'])
call cursor(2, 6)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?gamma?s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'last foo line', 'beta alpha', 'bar', 'x alpha y beta z'])
call cursor(1, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d?o?b+2;/o/s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'gamma foo  bar', '  foo bar foo', 'alpha beta gamma'])
call cursor(2, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?a?e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', '', 'last foo line'])
call cursor(2, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/^b/e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'last foo line', 'gamma foo  bar', ''])
call cursor(1, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /beta/e+1; a/e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', '', 'x alpha y beta z', 'gamma foo  bar', '  foo bar foo', 'bar', 'beta alpha', 'last foo line'])
call cursor(1, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?gamma?-1;?al?s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'alpha beta gamma', 'x alpha y beta z', 'bar'])
call cursor(2, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?alpha?;?zzz?s+1;/zzz/e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'gamma foo  bar', 'bar', 'beta alpha', '  foo bar foo'])
call cursor(2, 9)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2d/gamma/+1;??b+2;/o\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'bar', 'last foo line'])
call cursor(1, 2)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?gamma?e2;/r$/b+2;?a?\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', '', 'last foo line'])
call cursor(3, 9)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /r$/-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'gamma foo  bar', 'x alpha y beta z', '  foo bar foo', 'last foo line', 'beta alpha'])
call cursor(2, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /r$/e2;/^b/2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', '', 'alpha beta gamma', 'x alpha y beta z', 'last foo line', 'gamma foo  bar', '  foo bar foo', 'beta alpha'])
call cursor(1, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/^b/+1;/gamma/e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', '', 'bar'])
call cursor(2, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /bar/s+1;?al?-;/beta/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'alpha beta gamma', 'x alpha y beta z', 'gamma foo  bar', 'bar'])
call cursor(5, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2y/foo/s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'bar', 'gamma foo  bar', '', 'last foo line', '  foo bar foo', 'beta alpha'])
call cursor(7, 7)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /alpha/+;/a/e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', '', 'alpha beta gamma', 'x alpha y beta z', 'bar', 'beta alpha', '  foo bar foo'])
call cursor(6, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /a/s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'x alpha y beta z', '  foo bar foo', '', 'gamma foo  bar', 'alpha beta gamma'])
call cursor(1, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/beta/-1;//e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', '', 'beta alpha', 'x alpha y beta z'])
call cursor(2, 8)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /o/2;?foo?2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'alpha beta gamma', '', 'beta alpha'])
call cursor(3, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?a?s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', '  foo bar foo', 'bar'])
call cursor(2, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c?zzz?-;/bar/-;?gamma?+;/beta/e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'last foo line', '', 'bar', 'alpha beta gamma'])
call cursor(3, 2)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/alpha/-;/al\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'x alpha y beta z', 'gamma foo  bar', 'beta alpha', '', '  foo bar foo'])
call cursor(3, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/beta/+;?o?+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'bar', '', 'last foo line'])
call cursor(4, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/o/+1;/a/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', '  foo bar foo', '', 'gamma foo  bar', 'beta alpha', 'alpha beta gamma', 'bar'])
call cursor(7, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?bar?-;abeta?+;/r$/\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'gamma foo  bar', '', '  foo bar foo', 'alpha beta gamma', 'last foo line'])
call cursor(2, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?zzz?2;/^b/e;/o/2;/o/-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'beta alpha', '  foo bar foo', 'last foo line', 'gamma foo  bar'])
call cursor(5, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?alpha?+;/beta/e+1;?o?e2;/o\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'alpha beta gamma', 'gamma foo  bar', 'last foo line', 'beta alpha', '  foo bar foo'])
call cursor(1, 6)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?bar?\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'x alpha y beta z', 'alpha beta gamma'])
call cursor(3, 1)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?alpha?e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'alpha beta gamma', 'gamma foo  bar', 'last foo line'])
call cursor(2, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /foo/+;/beta/2;/gamma/;/foo/+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'last foo line', 'beta alpha'])
call cursor(2, 4)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?zzz?e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'beta alpha', 'bar'])
call cursor(3, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?^b?s+1;?al?e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'gamma foo  bar', 'beta alpha', 'last foo line', ''])
call cursor(1, 1)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?a?-1;/zzz/-1;?bar?+1;?a?2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'alpha beta gamma', 'last foo line', 'x alpha y beta z', ''])
call cursor(1, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?o?;/zzz/b+2;/al/\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'gamma foo  bar', 'bar'])
call cursor(2, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?alpha?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'beta alpha', 'gamma foo  bar', 'bar', '  foo bar foo', '', 'alpha beta gamma', 'last foo line'])
call cursor(4, 1)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?bar?s-2;//e;?foo?2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', '  foo bar foo', 'last foo line', 'x alpha y beta z', 'beta alpha'])
call cursor(1, 3)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2/o/e+1;/a/+;/^b/e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'alpha beta gamma', 'gamma foo  bar', 'beta alpha', '  foo bar foo'])
call cursor(5, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?alpha?-;xa/e+1;xbar?e-1;/foo/e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'beta alpha', 'gamma foo  bar', '  foo bar foo', 'x alpha y beta z', 'last foo line', 'alpha beta gamma'])
call cursor(3, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y??;/al/s+1;?foo?+;/r$/-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'x alpha y beta z', 'alpha beta gamma', '', 'last foo line'])
call cursor(5, 8)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ??b+2;/alpha/b+2;x^b?s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'gamma foo  bar', 'beta alpha', 'bar', 'last foo line', '', '  foo bar foo', 'x alpha y beta z'])
call cursor(6, 1)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /zzz/-1;?beta?s-2;//-1;?^b?b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'alpha beta gamma', 'last foo line', 'gamma foo  bar', ''])
call cursor(1, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2c?a?+;??e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'bar', 'alpha beta gamma', '  foo bar foo', 'last foo line', 'x alpha y beta z', '', 'beta alpha'])
call cursor(2, 5)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /r$/s+1;/a/+1;/o\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'gamma foo  bar', ''])
call cursor(2, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?a?-;//s-2;/o/2;xzzz?2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['bar', 'x alpha y beta z', 'gamma foo  bar'])
call cursor(1, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d?a?b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'x alpha y beta z', 'bar', 'alpha beta gamma', 'gamma foo  bar', ''])
call cursor(4, 9)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2c?foo?s+1;/^b/2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'beta alpha', 'bar', 'gamma foo  bar', 'x alpha y beta z', '  foo bar foo'])
call cursor(4, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?gamma?e;/al/+1;/gamma/\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', 'gamma foo  bar', 'x alpha y beta z', 'last foo line', '', 'bar', 'alpha beta gamma', '  foo bar foo'])
call cursor(3, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/alpha/e2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', '  foo bar foo', 'bar', 'last foo line', 'alpha beta gamma'])
call cursor(4, 3)
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2/gamma/-1;?foo?+\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'bar', '  foo bar foo'])
call cursor(2, 3)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! y//-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', '', 'beta alpha', 'x alpha y beta z', 'gamma foo  bar', 'last foo line'])
call cursor(4, 8)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! 2?bar?+1;/^b/+;?beta?s+1;?a?s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma', 'x alpha y beta z', 'bar'])
call cursor(3, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y/^b/s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['x alpha y beta z', 'gamma foo  bar', 'bar', 'alpha beta gamma'])
call cursor(4, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! y?beta?;/^b/2;?r$?e\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'gamma foo  bar', 'bar'])
call cursor(1, 10)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/a/-;/o/+;abar?-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['  foo bar foo', '', 'bar', 'last foo line', 'gamma foo  bar', 'alpha beta gamma', 'x alpha y beta z', 'beta alpha'])
call cursor(4, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c/r$/b+2;?o?2;?r$?;?r$?e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['beta alpha', '', '  foo bar foo', 'bar', 'x alpha y beta z', 'gamma foo  bar', 'last foo line', 'alpha beta gamma'])
call cursor(1, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! c?^b?-\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['gamma foo  bar', 'alpha beta gamma', '', 'last foo line', 'bar'])
call cursor(2, 8)
let v:errmsg = ''
let @" = ''
silent! execute "normal! //-1;?gamma?-1;//e2;/al/b+2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['last foo line', 'alpha beta gamma', 'bar'])
call cursor(3, 4)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/bar\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'x alpha y beta z', 'gamma foo  bar', 'beta alpha', '  foo bar foo'])
call cursor(2, 7)
let v:errmsg = ''
let @" = ''
silent! execute "normal! /foo/e2;/alpha/-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'x alpha y beta z', '  foo bar foo', 'beta alpha', 'last foo line', 'alpha beta gamma', 'bar'])
call cursor(5, 1)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! c//b+2;/foo/e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'last foo line', '', 'beta alpha', '  foo bar foo', 'bar', 'x alpha y beta z'])
call cursor(1, 10)
let @/ = 'beta'
let v:errmsg = ''
let @" = ''
silent! execute "normal! /bar/e+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'last foo line', 'bar', 'beta alpha'])
call cursor(4, 10)
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/gamma/b+2;a^b/;/alpha/s-2\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['', 'alpha beta gamma', 'beta alpha'])
call cursor(3, 6)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! ?zzz?+;/o/b+2; o/e-1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['alpha beta gamma', 'x alpha y beta z', '', 'beta alpha', 'last foo line', 'gamma foo  bar'])
call cursor(1, 3)
let @/ = 'foo'
let v:errmsg = ''
let @" = ''
silent! execute "normal! d/zzz/+1;?a?s+1\<CR>"
echo line('.') col('.') v:searchforward string(@/) string(v:errmsg) string(@")
echo string(getline(1, '$'))
let v:errmsg = ''
silent! normal! n
echo line('.') col('.') string(v:errmsg)
let v:errmsg = ''
silent! normal! N
echo line('.') col('.') string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(1, 1)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal viw*"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(1, 9)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal viw#"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(2, 1)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal vll*"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
silent! normal! n
echo line('.') col('.')
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(3, 1)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal v4l*"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
silent! normal! N
echo line('.') col('.')
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(5, 5)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal v3l*"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(5, 5)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal v3l#"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(1, 1)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal vj*"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(1, 5)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal vjh#"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(1, 1)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal V*"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(1, 3)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal V#"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(4, 3)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal Vk#"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(1, 1)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal \<C-V>jl*"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(1, 1)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal \<C-V>jl#"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(1, 2)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal \<C-V>jh#"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(1, 1)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal viw2*"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(4, 9)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal viw2#"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(4, 9)
set nowrapscan
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal viw*"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(1, 1)
set nowrapscan
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal viw#"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['', 'abc', ''])
call cursor(1, 1)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal v*"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['', 'abc', ''])
call cursor(1, 1)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal V#"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['ab', 'ab'])
call cursor(1, 1)
set hlsearch
nohlsearch
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal vl*"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['it''s it''s'])
call cursor(1, 1)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal v3l*"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(1, 1)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal v2l*"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
silent! normal! n
echo line('.') col('.')
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(1, 1)
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal viwo*"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar foo', 'a.b a*b a.b', 'x/y\z x/y\z', 'foo bar foo', 'end ~^$[ ~^$['])
call cursor(1, 1)
set selection=exclusive
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal vll*"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
"---
set report=0
call setline(1, ['foo', 'foo'])
call cursor(1, 1)
let @/ = 'old'
let v:errmsg = ''
let @" = 'keep'
silent! execute "normal viw*"
echo line('.') col('.') mode() v:searchforward v:hlsearch string(@/) string(histget('/', -1)) string(@") string(v:errmsg)
echo histnr('/') string(histget('/', -2))
"---
xmap *
xmap #
echo maparg('*', 'x') maparg('#', 'x')
echo string(maparg('#', 'x', 0, 1)->get('desc')) maparg('#', 'x', 0, 1).expr maparg('*', 'x', 0, 1).noremap
"---
call setline(1, ['', 'abc'])
call cursor(1, 1)
let v:errmsg = ''
execute "normal v*"
echo line('.') col('.') mode() string(@/) string(v:errmsg)
"---
set report=0
call setline(1, ['foo bar', 'xx bar yy', 'bar'])
call cursor(1, 1)
silent! execute "normal! /bar/e\<CR>"
call cursor(1, 5)
let v:errmsg = ''
silent! execute "normal viw*"
echo line('.') col('.') mode() v:searchforward string(@/) string(v:errmsg)
silent! normal! n
echo line('.') col('.')
"---
set report=0 ignorecase smartcase
call setline(1, ['Foo foo FOO', 'foo Foo'])
call cursor(1, 5)
let v:errmsg = ''
silent! execute "normal viw*"
echo line('.') col('.') string(@/)
call cursor(1, 1)
silent! execute "normal viw*"
echo line('.') col('.') string(@/)
"---
let d = maparg('*', 'x', 0, 1)
echo d.sid d.replace_keycodes d.lnum d.silent d.script has_key(d, 'rhs')
let d = maparg('#', 'x', 0, 1)
echo d.sid d.replace_keycodes d.lnum
let d = maparg('Y', 'n', 0, 1)
echo d.sid d.replace_keycodes d.rhs
let d = maparg('@', 'x', 0, 1)
echo d.sid d.replace_keycodes
echo len(filter(nvim_get_keymap('x'), {_, m -> m.lhs ==# '*' && m.sid == -8 && m.replace_keycodes == 1}))
verbose xmap *
verbose nmap Y
