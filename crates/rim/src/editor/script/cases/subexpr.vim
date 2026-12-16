set report=0
call setline(1, ['a-b-c', 'alpha beta gamma', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! .s/\n/\=submatch(0) ./ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', '\n', '\=' . 'submatch(0)', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/x/\=line('.')/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('last line', 'zzz', '\=' . '''a\b''', 'g')) v:errmsg
let v:errmsg = ''
silent! s/b/\=repeat(submatch(0), 2)/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', '', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('abc abc', 'zzz', {m -> m[0] . len(m)}, '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'a-b-c', 'alpha beta gamma', '  foo bar foo', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! $s/[a-z ]/\=Cnt()/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '日本 ünï', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', 'a', function('G', ['pre']), 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('a-b-c', '[0-9][0-9]*', {m -> toupper(m[0])}, 'g')) v:errmsg
let v:errmsg = ''
silent! %s/foo/\=toupper(submatch(0, 1)[0])/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '', 'alpha beta gamma', 'last line', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! $s/x/\=substitute(submatch(0), '[a-z]', '-', 'g')/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! %s/[0-9][0-9]*/\='\'/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! %s/o/\='a\b'/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'a-b-c', 'x1 y22 z333', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! .s/[a-z ]/\=submatch(0)/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! %s/[a-z ]/\='\'/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! s/^/\=1.5/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '日本 ünï', '  foo bar foo', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
echo string(substitute('abc abc', 'a', function('F'), 'g')) v:errmsg
let v:errmsg = ''
silent! %s/a/\=execute('echo 1')/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '日本 ünï', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! s/$/\=toupper(submatch(0))/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! 1,2s/\n/\=submatch(0)/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('  foo bar foo', 'x', '\=' . 'line(''.'') . '':'' . col(''.'')', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! %s/x/X/|s//~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
silent! 1,2s/\n/\=Cnt()/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! .s/a/\=['p', 'q']/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', '  foo bar foo', 'x1 y22 z333', 'alpha beta gamma', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(5, 1)
let v:errmsg = ''
silent! &&
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', '', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! s/a/~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
silent! %s/o/\=string(submatch(0, 1))/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! %s/o/\="<\n>"/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/a/\=repeat(submatch(0), 2)/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! &&
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
silent! %s/$/\=['p', 'q']/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma', 'a-b-c', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! $s/[a-z ]/\=Nope()/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('alpha beta gamma', '[a-z][a-z]*', function('F'), 'g')) v:errmsg
let v:errmsg = ''
silent! .s/\n/\=line('.')/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'x1 y22 z333', 'a-b-c', '', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('  foo bar foo', '[a-z][a-z]*', '\=' . 'execute(''echo 1'')', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', '  foo bar foo', 'x1 y22 z333', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
echo string(substitute('alpha beta gamma', 'zzz', {m -> string(m)}, '')) v:errmsg
let v:errmsg = ''
echo string(substitute('  foo bar foo', 'a', '\=' . 'submatch(0) . submatch(0)', '')) v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'o', '\=' . 'len(submatch(0))', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '日本 ünï', 'last line', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! .s/x/\=toupper(submatch(0, 1)[0])/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('x1 y22 z333', '[0-9][0-9]*', {m -> m[0] . len(m)}, '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'a-b-c', 'last line', '  foo bar foo', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('x1 y22 z333', '$', {m -> toupper(m[0])}, 'g')) v:errmsg
let v:errmsg = ''
silent! s/foo/\=execute('echo 1')/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'a-b-c', '日本 ünï', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
silent! %s/a/\=len(submatch(0))/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma', '', '日本 ünï', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! .s/foo/\=1.5/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'x1 y22 z333', '', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! s/a/\=submatch(0)/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', 'a-b-c', 'x1 y22 z333', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
echo string(substitute('abc abc', 'foo', function('toupper'), '')) v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'x', '\=' . 'toupper(submatch(0, 1)[0])', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '  foo bar foo', 'a-b-c', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('a-b-c', 'foo', '\=' . 'string(submatch(0, 1))', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'last line', 'a-b-c', 'x1 y22 z333', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', '[0-9][0-9]*', '\=' . '[]', 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('日本 ünï', 'foo', '\=' . '''a\b''', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('  foo bar foo', 'foo', '\=' . 'repeat(submatch(0), 2)', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! $s/[0-9][0-9]*/\=line('.')/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! %s/foo/\='\'/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'x1 y22 z333', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! %s/x/\=['p', 'q']/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('last line', '[a-z ]', '\=' . 'toupper(submatch(0))', '')) v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'b', '\=' . '''a\b''', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'alpha beta gamma', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '\n', '\=' . '''a\b''', '')) v:errmsg
let v:errmsg = ''
echo string(substitute('', '[a-z][a-z]*', function('toupper'), '')) v:errmsg
let v:errmsg = ''
silent! s/b/\=substitute(submatch(0), '[a-z]', '-', 'g')/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '  foo bar foo', '日本 ünï', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! s/a/~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('  foo bar foo', 'x', function('toupper'), '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'x1 y22 z333', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! s
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', '\n', '\=' . 'g:n', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'a-b-c', 'last line', '日本 ünï', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! %&&
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '  foo bar foo', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('  foo bar foo', 'o', '\=' . '{''k'': submatch(0)}', 'g')) v:errmsg
let v:errmsg = ''
silent! $s/foo/\=Nope()/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', '[0-9][0-9]*', {-> 'X'}, '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', '', 'x1 y22 z333', '日本 ünï', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! s/a/\='\'/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'foo', '\=' . 'string(submatch(0, 1))', '')) v:errmsg
let v:errmsg = ''
silent! s/a/~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('', '[a-z][a-z]*', function('F'), 'g')) v:errmsg
let v:errmsg = ''
silent! s/a/~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'last line', 'x1 y22 z333', 'a-b-c', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
silent! .s/^/\='\'/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('last line', 'zzz', '\=' . 'Nope()', 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('日本 ünï', '$', '\=' . 'col(''.'')', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'a-b-c', '日本 ünï', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('a-b-c', 'b', function('F'), 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'foo', '\=' . 'execute(''echo 1'')', '')) v:errmsg
let v:errmsg = ''
silent! 1,2s/a/\='a\b'/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'a-b-c', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'zzz', {m -> toupper(m[0])}, '')) v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', '\n', function('F'), 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'last line', 'a-b-c', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! s/a/~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', '$', '\=' . 'submatch(0) .', '')) v:errmsg
let v:errmsg = ''
silent! s/a/~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', '日本 ünï', 'x1 y22 z333', '  foo bar foo', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(5, 1)
let v:errmsg = ''
silent! s/[a-z][a-z]*/\='\'/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'b', {m -> string(m)}, '')) v:errmsg
let v:errmsg = ''
silent! 1,2s/[a-z ]/\=submatch(1)/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/b/\=execute('echo 1')/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'foo', '\=' . 'string(submatch(0, 1))', '')) v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', '$', function('toupper'), 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'x1 y22 z333', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! s/$/\='\'/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! s/foo/\={'k': submatch(0)}/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', 'a-b-c', 'last line', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/$/\=Nope()/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! 1,2s/^/\=[]/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! %s/[a-z ]/\=toupper(submatch(0))/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! $s/[a-z ]/\=string(submatch(0, 1))/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'last line', '  foo bar foo', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
silent! 1,2s/$/\=Nope()/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'a-b-c', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! 1,2s/x/\=42/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'x1 y22 z333', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! $s/x/\="<\n>"/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', '$', '\=' . '"<\n>"', '')) v:errmsg
let v:errmsg = ''
silent! 1,2s/[a-z ]/\="<\n>"/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma', '日本 ünï', 'x1 y22 z333', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('alpha beta gamma', '\n', {m -> toupper(m[0])}, '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! .s/[a-z ]/\=Nope()/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! $s/$/\=line('.')/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('  foo bar foo', '[0-9][0-9]*', {m -> string(m)}, 'g')) v:errmsg
let v:errmsg = ''
silent! %s/x/\=42/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '', 'a-b-c', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('a-b-c', 'a', '\=' . '"a\rb"', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', '', '日本 ünï', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('  foo bar foo', 'zzz', function('F'), 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma', '', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! %s/o/\=string(submatch(0, 1))/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'alpha beta gamma', '', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/[0-9][0-9]*/\=repeat(submatch(0), 2)/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', '', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('', '$', '\=' . 'submatch(0) .', '')) v:errmsg
let v:errmsg = ''
echo string(substitute('日本 ünï', 'x', '\=' . 'line(''.'') . '':'' . col(''.'')', 'g')) v:errmsg
let v:errmsg = ''
silent! $s/o/\=submatch(0) ./
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '', '日本 ünï', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '$', '\=' . 'repeat(submatch(0), 2)', '')) v:errmsg
let v:errmsg = ''
echo string(substitute('a-b-c', 'foo', '\=' . 'col(''.'')', '')) v:errmsg
let v:errmsg = ''
silent! s/a/\=toupper(submatch(0))/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'x1 y22 z333', 'alpha beta gamma', 'last line', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('last line', 'zzz', '\=' . 'col(''.'')', 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('a-b-c', 'o', '\=' . 'string(submatch(0, 1))', 'g')) v:errmsg
let v:errmsg = ''
silent! s/foo/\=['p', 'q']/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'last line', 'x1 y22 z333', 'a-b-c', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/foo/\=g:n/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('', '^', {-> 'X'}, 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '', '日本 ünï', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! $s/\n/\='\'/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', 'o', function('toupper'), 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'alpha beta gamma', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/b/\=['p', 'q']/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('a-b-c', '[a-z ]', '\=' . 'repeat(submatch(0), 2)', '')) v:errmsg
let v:errmsg = ''
echo string(substitute('last line', '[a-z ]', '\=' . '[]', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '', 'last line', '日本 ünï', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
silent! &&
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'x1 y22 z333', '  foo bar foo', 'last line', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', 'x', function('F'), '')) v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', '$', '\=' . 'g:n', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! %s/x/X/|s//~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! s/zzz/\=submatch(0) . submatch(0)/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! %s/zzz/\=string(submatch(0, 1))/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! 1,2s/a/\=substitute(submatch(0), '[a-z]', '-', 'g')/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', 'x1 y22 z333', '  foo bar foo', 'a-b-c', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', 'zzz', {-> 'X'}, 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'o', '\=' . 'toupper(submatch(0, 1)[0])', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('', '\n', {m -> m[0] . len(m)}, '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! $s/o/\=['p', 'q']/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! $s/o/\=1.5/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! %s/\n/\=['p', 'q']/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '  foo bar foo', '日本 ünï', 'last line', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/x/\=toupper(submatch(0))/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'zzz', {m -> toupper(m[0])}, '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! .s/[a-z][a-z]*/\=submatch(0) ./ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('日本 ünï', '\n', function('toupper'), 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', '  foo bar foo', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('alpha beta gamma', '[0-9][0-9]*', function('toupper'), 'g')) v:errmsg
let v:errmsg = ''
silent! s//\=toupper(submatch(0))/g
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'x1 y22 z333', '日本 ünï', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
silent! %s/foo/\=submatch(0) . submatch(0)/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! &&
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('x1 y22 z333', '[a-z ]', {m -> toupper(m[0])}, 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('abc abc', 'zzz', '\=' . 'line(''.'')', 'g')) v:errmsg
let v:errmsg = ''
silent! 1,2s/[a-z ]/\=line('.')/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', '', 'alpha beta gamma', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '\n', '\=' . '[''p'', ''q'']', 'g')) v:errmsg
let v:errmsg = ''
silent! s//\=toupper(submatch(0))/g
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! $s/b/\=repeat(submatch(0), 2)/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', 'a-b-c', '  foo bar foo', 'x1 y22 z333', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/[a-z ]/\=g:n/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'a-b-c', '', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! %s/$/\=Cnt()/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'x1 y22 z333', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! $s/a/\='a\b'/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('日本 ünï', 'b', '\=' . 'string(submatch(0, 1))', 'g')) v:errmsg
let v:errmsg = ''
silent! %s/$/\="a\rb"/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '', '  foo bar foo', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! .s/[a-z ]/\=substitute(submatch(0), '[a-z]', '-', 'g')/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'o', '\=' . '[]', '')) v:errmsg
let v:errmsg = ''
silent! $s/^/\=[]/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'alpha beta gamma', '  foo bar foo', 'a-b-c', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('abc abc', 'o', '\=' . 'string(submatch(0, 1))', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', 'alpha beta gamma', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! .s/zzz/\=['p', 'q']/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('alpha beta gamma', '[a-z ]', '\=' . 'submatch(1)', 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('alpha beta gamma', '[a-z ]', '\=' . '''\''', '')) v:errmsg
let v:errmsg = ''
echo string(substitute('日本 ünï', '[a-z][a-z]*', '\=' . 'col(''.'')', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', 'a-b-c', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('alpha beta gamma', 'foo', '\=' . '[''p'', ''q'']', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'alpha beta gamma', 'x1 y22 z333', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! %s/x/X/|s//~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'last line', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/[a-z][a-z]*/\=line('.')/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'x1 y22 z333', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! .s/[a-z ]/\='\'/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'b', function('G', ['pre']), 'g')) v:errmsg
let v:errmsg = ''
silent! $s/a/\=Nope()/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', '日本 ünï', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('', 'o', '\=' . 'string(submatch(0, 1))', 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('', '[a-z ]', '\=' . 'line(''.'')', '')) v:errmsg
let v:errmsg = ''
silent! $s/o/\={'k': submatch(0)}/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('a-b-c', 'foo', '\=' . 'substitute(submatch(0), ''[a-z]'', ''-'', ''g'')', '')) v:errmsg
let v:errmsg = ''
silent! 1,2s/[a-z][a-z]*/\={'k': submatch(0)}/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'b', '\=' . 'string(submatch(0, 1))', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! s/zzz/\=Nope()/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! s//\=toupper(submatch(0))/g
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! .s/$/\={'k': submatch(0)}/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! .s/a/\=line('.')/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('', '[a-z ]', '\=' . 'Cnt()', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('  foo bar foo', 'x', '\=' . 'submatch(0) .', 'g')) v:errmsg
let v:errmsg = ''
silent! $s/^/\=execute('echo 1')/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('a-b-c', '[a-z][a-z]*', '\=' . 'line(''.'') . '':'' . col(''.'')', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'last line', 'x1 y22 z333', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'b', {m -> string(m)}, 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', '[a-z ]', function('F'), '')) v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'zzz', '\=' . 'line(''.'')', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'last line', 'alpha beta gamma', 'a-b-c', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! %s/[0-9][0-9]*/\=42/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('last line', '[a-z][a-z]*', '\=' . 'g:n', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '', '  foo bar foo', 'last line', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
echo string(substitute('', '\n', '\=' . 'string(submatch(0, 1))', '')) v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'b', '\=' . 'line(''.'')', '')) v:errmsg
let v:errmsg = ''
silent! s//\=toupper(submatch(0))/g
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', '日本 ünï', 'a-b-c', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! %s/zzz/\=Cnt()/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'a-b-c', '  foo bar foo', '', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! $s/foo/\=toupper(submatch(0, 1)[0])/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! s/a/~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! %s/o/\=repeat(submatch(0), 2)/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! s/a/\=42/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('', 'a', '\=' . 'submatch(0)', 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'b', '\=' . 'line(''.'') . '':'' . col(''.'')', '')) v:errmsg
let v:errmsg = ''
silent! %&&
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '', '日本 ünï', '  foo bar foo', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', '^', {m -> m[0] . len(m)}, '')) v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', '$', '\=' . 'line(''.'') . '':'' . col(''.'')', '')) v:errmsg
let v:errmsg = ''
silent! 1,2s/[a-z][a-z]*/\=col('.')/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '', '日本 ünï', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! s
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', '^', function('F'), 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', '^', {m -> toupper(m[0])}, '')) v:errmsg
let v:errmsg = ''
silent! .s/a/\=submatch(0)/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', '  foo bar foo', 'a-b-c', '日本 ünï', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(5, 1)
let v:errmsg = ''
echo string(substitute('  foo bar foo', '^', '\=' . '42', 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('a-b-c', '[a-z ]', '\=' . '42', '')) v:errmsg
let v:errmsg = ''
echo string(substitute('a-b-c', '[a-z ]', '\=' . 'col(''.'')', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'a-b-c', 'x1 y22 z333', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
echo string(substitute('alpha beta gamma', 'x', '\=' . 'substitute(submatch(0), ''[a-z]'', ''-'', ''g'')', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'a-b-c', 'alpha beta gamma', 'last line', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! &&
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', 'o', '\=' . '42', '')) v:errmsg
let v:errmsg = ''
silent! $s/b/\=g:n/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! s/x/\=string(submatch(0, 1))/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/x/\=submatch(1)/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! $s/zzz/\=g:n/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'b', '\=' . 'string(submatch(0, 1))', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '', 'alpha beta gamma', '  foo bar foo', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(5, 1)
let v:errmsg = ''
silent! %s/a/\="a\rb"/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'alpha beta gamma', 'last line', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '[0-9][0-9]*', '\=' . 'Nope()', '')) v:errmsg
let v:errmsg = ''
silent! 1,2s/b/\='\'/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'last line', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! s/a/~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', '[0-9][0-9]*', '\=' . '[''p'', ''q'']', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! s/a/~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'x1 y22 z333', 'last line', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! s//\=toupper(submatch(0))/g
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', '[a-z ]', function('F'), 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('last line', 'x', '\=' . 'execute(''echo 1'')', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'alpha beta gamma', '日本 ünï', 'last line', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(5, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', '[a-z][a-z]*', '\=' . '[]', '')) v:errmsg
let v:errmsg = ''
silent! .s/x/\=submatch(0) . submatch(0)/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('日本 ünï', 'o', '\=' . '"<\n>"', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '日本 ünï', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('  foo bar foo', 'foo', '\=' . '42', 'g')) v:errmsg
let v:errmsg = ''
silent! $s/[a-z][a-z]*/\=string(submatch(0, 1))/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('日本 ünï', 'foo', '\=' . 'toupper(submatch(0, 1)[0])', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'x1 y22 z333', '日本 ünï', 'alpha beta gamma', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('', '[0-9][0-9]*', function('G', ['pre']), 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'foo', '\=' . 'string(submatch(0, 1))', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/foo/\='a\b'/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'a-b-c', '  foo bar foo', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
silent! 1,2s/a/\=submatch(0)/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! $s/o/\=toupper(submatch(0))/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', '日本 ünï', 'last line', 'alpha beta gamma', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! .s/[a-z ]/\=string(submatch(0, 1))/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! 1,2s/[a-z][a-z]*/\="<\n>"/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! s/^/\=submatch(0) ./
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', 'x1 y22 z333', '日本 ünï', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! $s/[0-9][0-9]*/\=toupper(submatch(0))/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'x1 y22 z333', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('', 'b', {-> 'X'}, '')) v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'x', '\=' . '[''p'', ''q'']', 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('', '\n', function('G', ['pre']), 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'alpha beta gamma', '', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
silent! .s/o/\='\'/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! .s/x/\=toupper(submatch(0, 1)[0])/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! $s/$/\=g:n/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '日本 ünï', 'x1 y22 z333', 'last line', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/\n/\="<\n>"/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! .s/^/\=Cnt()/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! .s/zzz/\=col('.')/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'last line', '日本 ünï', 'x1 y22 z333', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! s/$/\=42/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('alpha beta gamma', 'x', {-> 'X'}, '')) v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'zzz', {m -> toupper(m[0])}, '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'a-b-c', 'x1 y22 z333', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! $s/[0-9][0-9]*/\=toupper(submatch(0, 1)[0])/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! 1,2s/[a-z][a-z]*/\=['p', 'q']/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('', 'o', {-> 'X'}, 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'alpha beta gamma', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '[a-z ]', '\=' . '42', '')) v:errmsg
let v:errmsg = ''
silent! 1,2s/[a-z ]/\=['p', 'q']/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! .s/zzz/\=['p', 'q']/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', '  foo bar foo', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! 1,2s/o/\="a\rb"/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('alpha beta gamma', 'zzz', '\=' . '[''p'', ''q'']', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! $s/o/\=submatch(1)/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! 1,2s/$/\=1.5/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'foo', '\=' . 'Nope()', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'alpha beta gamma', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! s/b/\=repeat(submatch(0), 2)/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! $s/x/\=submatch(0)/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! $s/$/\=['p', 'q']/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', '日本 ünï', 'last line', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! &&
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '', 'alpha beta gamma', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! %s/[0-9][0-9]*/\=len(submatch(0))/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('alpha beta gamma', 'foo', function('G', ['pre']), '')) v:errmsg
let v:errmsg = ''
echo string(substitute('', '\n', '\=' . 'col(''.'')', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'alpha beta gamma', 'a-b-c', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
silent! s/zzz/\=line('.') . ':' . col('.')/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'last line', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', '$', '\=' . 'Cnt()', 'g')) v:errmsg
let v:errmsg = ''
silent! 1,2s/[a-z ]/\=toupper(submatch(0))/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', '[a-z][a-z]*', '\=' . '{''k'': submatch(0)}', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', '', '  foo bar foo', 'last line', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! .s/^/\=submatch(0) . submatch(0)/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! 1,2s/[a-z][a-z]*/\=toupper(submatch(0, 1)[0])/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! .s/[a-z][a-z]*/\=[]/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '[0-9][0-9]*', function('G', ['pre']), '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'last line', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('last line', 'x', '\=' . 'string(submatch(0, 1))', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'x1 y22 z333', '', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('  foo bar foo', '[a-z][a-z]*', '\=' . '"<\n>"', '')) v:errmsg
let v:errmsg = ''
silent! %s/foo/\=g:n/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('last line', '[a-z][a-z]*', {m -> string(m)}, 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('last line', 'foo', {m -> toupper(m[0])}, 'g')) v:errmsg
let v:errmsg = ''
silent! %s/[a-z ]/\=execute('echo 1')/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'x1 y22 z333', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('last line', 'a', '\=' . 'submatch(1)', '')) v:errmsg
let v:errmsg = ''
echo string(substitute('last line', '[0-9][0-9]*', '\=' . 'submatch(1)', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', '日本 ünï', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! $s/o/\=Nope()/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', '\n', {-> 'X'}, 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('日本 ünï', 'foo', '\=' . 'string(submatch(0, 1))', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', '日本 ünï', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('alpha beta gamma', 'a', {m -> toupper(m[0])}, '')) v:errmsg
let v:errmsg = ''
silent! .s/^/\=submatch(0) . submatch(0)/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'x1 y22 z333', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! s/zzz/\=Cnt()/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('a-b-c', '\n', {m -> toupper(m[0])}, 'g')) v:errmsg
let v:errmsg = ''
silent! .s/[a-z][a-z]*/\=col('.')/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', '日本 ünï', 'a-b-c', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('last line', '[a-z][a-z]*', '\=' . '1.5', 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('a-b-c', 'zzz', '\=' . 'submatch(0) .', '')) v:errmsg
let v:errmsg = ''
silent! %&&
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'x1 y22 z333', 'last line', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', 'zzz', '\=' . '[''p'', ''q'']', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'a-b-c', '  foo bar foo', 'x1 y22 z333', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(5, 1)
let v:errmsg = ''
silent! %s/x/\=string(submatch(0, 1))/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('  foo bar foo', 'foo', '\=' . '42', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', '  foo bar foo', '日本 ünï', 'last line', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! $s/a/\='\'/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', 'x1 y22 z333', 'a-b-c', '  foo bar foo', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', 'o', '\=' . 'repeat(submatch(0), 2)', 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('last line', 'x', '\=' . '{''k'': submatch(0)}', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', '  foo bar foo', 'a-b-c', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! %s/[a-z][a-z]*/\=len(submatch(0))/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'a', {m -> m[0] . len(m)}, '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'alpha beta gamma', 'a-b-c', '  foo bar foo', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! .s/o/\=len(submatch(0))/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('alpha beta gamma', '$', '\=' . 'col(''.'')', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'last line', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '[a-z ]', '\=' . '1.5', 'g')) v:errmsg
let v:errmsg = ''
silent! $s/$/\=line('.') . ':' . col('.')/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '  foo bar foo', 'x1 y22 z333', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('abc abc', 'b', '\=' . 'Cnt()', '')) v:errmsg
let v:errmsg = ''
silent! $s/\n/\="<\n>"/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', '  foo bar foo', 'alpha beta gamma', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! .s/[0-9][0-9]*/\="<\n>"/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'a-b-c', 'last line', 'alpha beta gamma', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('last line', 'b', {m -> string(m)}, '')) v:errmsg
let v:errmsg = ''
silent! s/$/\=line('.') . ':' . col('.')/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'zzz', '\=' . 'submatch(0) . submatch(0)', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'x1 y22 z333', '', 'last line', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('last line', '\n', '\=' . 'string(submatch(0, 1))', 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('last line', 'foo', function('F'), 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '  foo bar foo', 'x1 y22 z333', 'last line', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '^', '\=' . '"<\n>"', '')) v:errmsg
let v:errmsg = ''
echo string(substitute('a-b-c', 'foo', '\=' . '1.5', 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', '[a-z][a-z]*', '\=' . '''a\b''', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', '', 'last line', 'a-b-c', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! 1,2s/[a-z][a-z]*/\=toupper(submatch(0, 1)[0])/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('', '[0-9][0-9]*', '\=' . '"<\n>"', 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('last line', 'foo', '\=' . '''a\b''', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', 'a-b-c', 'x1 y22 z333', '日本 ünï', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(5, 1)
let v:errmsg = ''
echo string(substitute('', '[a-z ]', {-> 'X'}, '')) v:errmsg
let v:errmsg = ''
echo string(substitute('a-b-c', '^', '\=' . 'Nope()', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'alpha beta gamma', 'x1 y22 z333', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('', 'x', {-> 'X'}, 'g')) v:errmsg
let v:errmsg = ''
silent! %s/x/X/|s//~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', '  foo bar foo', 'alpha beta gamma', '', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! %s/x/\=string(submatch(0, 1))/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('', 'x', '\=' . '[]', '')) v:errmsg
let v:errmsg = ''
silent! .s/$/\=line('.')/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', '', '  foo bar foo', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('abc abc', 'b', '\=' . '[]', 'g')) v:errmsg
let v:errmsg = ''
silent! s
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '  foo bar foo', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! %s/[0-9][0-9]*/\=1.5/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('last line', '[a-z ]', function('F'), '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! s/x/\="a\rb"/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! %s/x/X/|s//~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('  foo bar foo', '[a-z ]', '\=' . '{''k'': submatch(0)}', 'g')) v:errmsg
let v:errmsg = ''
silent! %s/o/\="<\n>"/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'last line', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('last line', '$', {m -> toupper(m[0])}, '')) v:errmsg
let v:errmsg = ''
silent! 1,2s/foo/\=42/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'x', function('G', ['pre']), 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'x1 y22 z333', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'o', {m -> toupper(m[0])}, '')) v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'a', '\=' . 'submatch(1)', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'alpha beta gamma', 'last line', '  foo bar foo', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('alpha beta gamma', '$', {m -> string(m)}, '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'x1 y22 z333', 'a-b-c', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
silent! $s/o/\={'k': submatch(0)}/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', '日本 ünï', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('alpha beta gamma', '[0-9][0-9]*', function('toupper'), '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'a-b-c', '', '日本 ünï', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(5, 1)
let v:errmsg = ''
silent! .s/[0-9][0-9]*/\='a\b'/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! $s/b/\=submatch(1)/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! .s/[a-z ]/\=[]/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('  foo bar foo', 'foo', '\=' . 'len(submatch(0))', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('abc abc', 'x', function('toupper'), 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', 'alpha beta gamma', 'a-b-c', '日本 ünï', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(5, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', '$', function('toupper'), '')) v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', '[0-9][0-9]*', '\=' . 'repeat(submatch(0), 2)', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'a-b-c', 'last line', '  foo bar foo', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(5, 1)
let v:errmsg = ''
echo string(substitute('  foo bar foo', 'zzz', function('G', ['pre']), 'g')) v:errmsg
let v:errmsg = ''
silent! 1,2s/zzz/\=submatch(1)/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', '[0-9][0-9]*', '\=' . '"a\rb"', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'x1 y22 z333', 'a-b-c', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! s/[0-9][0-9]*/\="<\n>"/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', 'a-b-c', 'x1 y22 z333', '日本 ünï', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('last line', '$', '\=' . 'Nope()', 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'zzz', '\=' . 'string(submatch(0, 1))', '')) v:errmsg
let v:errmsg = ''
silent! 1,2s/foo/\=line('.')/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'a-b-c', '', 'x1 y22 z333', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('alpha beta gamma', 'x', '\=' . 'line(''.'')', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', '  foo bar foo', 'last line', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '[a-z][a-z]*', '\=' . 'Cnt()', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '  foo bar foo', 'x1 y22 z333', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('abc abc', 'a', '\=' . '1.5', 'g')) v:errmsg
let v:errmsg = ''
silent! s/b/\=1.5/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('last line', 'zzz', '\=' . 'toupper(submatch(0))', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'a-b-c', '  foo bar foo', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! s/a/\={'k': submatch(0)}/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '  foo bar foo', 'last line', '日本 ünï', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(5, 1)
let v:errmsg = ''
echo string(substitute('alpha beta gamma', 'zzz', '\=' . 'repeat(submatch(0), 2)', '')) v:errmsg
let v:errmsg = ''
silent! 1,2s/$/\=toupper(submatch(0, 1)[0])/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', '日本 ünï', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! $s/b/\="<\n>"/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '$', '\=' . 'Cnt()', 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('  foo bar foo', '[a-z][a-z]*', '\=' . 'line(''.'')', '')) v:errmsg
let v:errmsg = ''
silent! .s/foo/\=line('.') . ':' . col('.')/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'a-b-c', '日本 ünï', 'alpha beta gamma', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
echo string(substitute('alpha beta gamma', 'a', function('F'), 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! s/$/\='\'/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! $s/[0-9][0-9]*/\='a\b'/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', '日本 ünï', 'alpha beta gamma', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', 'foo', '\=' . '[''p'', ''q'']', '')) v:errmsg
let v:errmsg = ''
echo string(substitute('a-b-c', 'b', function('F'), '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', '  foo bar foo', 'a-b-c', 'alpha beta gamma', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! s/^/\=g:n/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('a-b-c', 'x', '\=' . 'toupper(submatch(0))', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('abc abc', 'o', {m -> m[0] . len(m)}, 'g')) v:errmsg
let v:errmsg = ''
silent! 1,2s/[0-9][0-9]*/\=submatch(0) ./gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'a-b-c', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/^/\=['p', 'q']/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! $s/[a-z ]/\=['p', 'q']/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! %s/$/\=g:n/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', '  foo bar foo', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', '[0-9][0-9]*', '\=' . 'string(submatch(0, 1))', 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('  foo bar foo', '[a-z ]', {m -> toupper(m[0])}, 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'alpha beta gamma', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! .s/o/\=execute('echo 1')/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('alpha beta gamma', 'foo', '\=' . 'string(submatch(0, 1))', '')) v:errmsg
let v:errmsg = ''
silent! $s/[a-z ]/\=string(submatch(0, 1))/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! %s/^/\=submatch(0)/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('  foo bar foo', 'x', '\=' . '[''p'', ''q'']', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '日本 ünï', 'alpha beta gamma', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! %s/\n/\=toupper(submatch(0))/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'zzz', {-> 'X'}, '')) v:errmsg
let v:errmsg = ''
echo string(substitute('日本 ünï', '^', '\=' . 'submatch(0) .', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', 'alpha beta gamma', 'a-b-c', '  foo bar foo', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! s
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('', '[0-9][0-9]*', '\=' . '[]', '')) v:errmsg
let v:errmsg = ''
silent! .s/$/\=len(submatch(0))/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '日本 ünï', 'a-b-c', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
silent! s/\n/\=string(submatch(0, 1))/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! %s/x/\=42/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'a', '\=' . '''\''', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'x1 y22 z333', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! $s/x/\="a\rb"/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', '[a-z ]', '\=' . 'toupper(submatch(0))', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'x1 y22 z333', '日本 ünï', 'alpha beta gamma', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! s/$/\='\'/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'o', '\=' . '''\''', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! s/b/\=['p', 'q']/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! s//\=toupper(submatch(0))/g
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
silent! .s/foo/\=g:n/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', '  foo bar foo', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! .s/zzz/\={'k': submatch(0)}/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! 1,2s/^/\="<\n>"/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'a-b-c', '  foo bar foo', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! 1,2s/x/\=submatch(0) ./
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! %s/x/X/|s//~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'x1 y22 z333', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! $s/$/\=string(submatch(0, 1))/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! $s/[a-z][a-z]*/\=col('.')/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', 'x1 y22 z333', '', '  foo bar foo', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
silent! %&&
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'a-b-c', '日本 ünï', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'foo', '\=' . 'line(''.'') . '':'' . col(''.'')', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', '', '日本 ünï', 'alpha beta gamma', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
echo string(substitute('last line', 'zzz', '\=' . 'toupper(submatch(0))', '')) v:errmsg
let v:errmsg = ''
echo string(substitute('', '$', '\=' . '[''p'', ''q'']', 'g')) v:errmsg
let v:errmsg = ''
silent! s/zzz/\=[]/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', '日本 ünï', 'x1 y22 z333', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! %s/b/\=col('.')/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'a', '\=' . 'line(''.'') . '':'' . col(''.'')', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '日本 ünï', 'last line', '  foo bar foo', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
silent! $s/$/\=g:n/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'alpha beta gamma', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('a-b-c', 'o', function('toupper'), 'g')) v:errmsg
let v:errmsg = ''
silent! .s/a/\=submatch(0) . submatch(0)/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', '', '日本 ünï', 'a-b-c', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
silent! .s/[a-z][a-z]*/\=Cnt()/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('', 'b', {m -> m[0] . len(m)}, '')) v:errmsg
let v:errmsg = ''
echo string(substitute('日本 ünï', 'zzz', '\=' . 'submatch(0) . submatch(0)', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'a-b-c', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('a-b-c', '\n', '\=' . 'line(''.'')', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('abc abc', 'o', '\=' . 'repeat(submatch(0), 2)', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! %s/[a-z ]/\=submatch(0) ./g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! 1,2s/foo/\=[]/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'zzz', {m -> toupper(m[0])}, '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'x1 y22 z333', '', '日本 ünï', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
echo string(substitute('', '[0-9][0-9]*', '\=' . 'toupper(submatch(0))', 'g')) v:errmsg
let v:errmsg = ''
silent! s/a/~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
silent! %s/[a-z][a-z]*/\=substitute(submatch(0), '[a-z]', '-', 'g')/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('abc abc', 'x', '\=' . '''\''', '')) v:errmsg
let v:errmsg = ''
silent! %s/$/\=line('.') . ':' . col('.')/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', '\n', {m -> string(m)}, '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('abc abc', 'b', '\=' . '"<\n>"', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'x1 y22 z333', '', 'last line', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(5, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '[0-9][0-9]*', '\=' . '''a\b''', 'g')) v:errmsg
let v:errmsg = ''
silent! &&
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', '$', '\=' . 'len(submatch(0))', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', 'a-b-c', '日本 ünï', 'x1 y22 z333', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'foo', function('toupper'), '')) v:errmsg
let v:errmsg = ''
echo string(substitute('a-b-c', '[a-z ]', '\=' . '[]', '')) v:errmsg
let v:errmsg = ''
silent! s/b/\=submatch(0) ./g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'last line', 'alpha beta gamma', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('', 'o', '\=' . '[]', '')) v:errmsg
let v:errmsg = ''
silent! s/zzz/\="<\n>"/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('日本 ünï', 'foo', {m -> toupper(m[0])}, 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', '', 'alpha beta gamma', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! %s/b/\=string(submatch(0, 1))/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! $s/[a-z ]/\=['p', 'q']/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! %s/x/X/|s//~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '\n', function('F'), '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '[a-z ]', function('G', ['pre']), 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('日本 ünï', 'zzz', '\=' . 'string(submatch(0, 1))', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! s
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
silent! %s/^/\=toupper(submatch(0))/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'foo', '\=' . 'repeat(submatch(0), 2)', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('abc abc', 'b', '\=' . 'execute(''echo 1'')', '')) v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'x', '\=' . '"a\rb"', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'a-b-c', 'last line', '  foo bar foo', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(5, 1)
let v:errmsg = ''
silent! s/a/~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', '', '日本 ünï', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '$', '\=' . 'substitute(submatch(0), ''[a-z]'', ''-'', ''g'')', 'g')) v:errmsg
let v:errmsg = ''
silent! %s/foo/\=execute('echo 1')/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! $s/[0-9][0-9]*/\='\'/e
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! %&&
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! s
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
silent! %s/x/X/|s//~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', 'last line', '  foo bar foo', '', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! %&&
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('日本 ünï', '$', '\=' . 'Cnt()', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', '日本 ünï', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', 'a', '\=' . '"a\rb"', 'g')) v:errmsg
let v:errmsg = ''
silent! 1,2s/foo/\='\'/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', '', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! %s/o/\=g:n/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '日本 ünï', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', '[0-9][0-9]*', '\=' . 'submatch(0)', 'g')) v:errmsg
let v:errmsg = ''
silent! &&
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('日本 ünï', '[0-9][0-9]*', {m -> m[0] . len(m)}, '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! &&
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
silent! %&&
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
silent! $s/b/\=[]/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'a-b-c', 'x1 y22 z333', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('x1 y22 z333', '\n', '\=' . '{''k'': submatch(0)}', '')) v:errmsg
let v:errmsg = ''
echo string(substitute('a-b-c', 'o', '\=' . 'toupper(submatch(0))', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'x1 y22 z333', '', 'a-b-c', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('x1 y22 z333', '[a-z ]', {m -> string(m)}, 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', 'alpha beta gamma', '日本 ünï', '  foo bar foo', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
silent! s/o/\=toupper(submatch(0, 1)[0])/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '  foo bar foo', '日本 ünï', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
echo string(substitute('  foo bar foo', 'o', {m -> m[0] . len(m)}, '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '日本 ünï', 'x1 y22 z333', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('x1 y22 z333', '$', '\=' . 'execute(''echo 1'')', '')) v:errmsg
let v:errmsg = ''
echo string(substitute('', 'zzz', '\=' . '"<\n>"', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', '日本 ünï', 'a-b-c', '  foo bar foo', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! s/a/\=1.5/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! s/[a-z][a-z]*/\=col('.')/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('  foo bar foo', '[a-z][a-z]*', '\=' . '''\''', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '[0-9][0-9]*', {m -> m[0] . len(m)}, '')) v:errmsg
let v:errmsg = ''
silent! %s/b/\=['p', 'q']/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'b', '\=' . '''a\b''', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['x1 y22 z333', '', 'alpha beta gamma', '  foo bar foo', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
silent! $s/x/\=len(submatch(0))/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! .s/[a-z][a-z]*/\=execute('echo 1')/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! .s/^/\='\'/ge
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('日本 ünï', '$', {m -> m[0] . len(m)}, '')) v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'foo', '\=' . 'line(''.'') . '':'' . col(''.'')', 'g')) v:errmsg
let v:errmsg = ''
silent! 1,2s/[a-z ]/\=1.5/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'alpha beta gamma', '', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('  foo bar foo', 'a', '\=' . 'g:n', '')) v:errmsg
let v:errmsg = ''
silent! .s/$/\=submatch(0)/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('alpha beta gamma', '[0-9][0-9]*', '\=' . 'Nope()', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'last line', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! %s/[a-z ]/\=submatch(0)/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! $s/zzz/\=submatch(0)/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'last line', ''])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '^', '\=' . 'submatch(0) . submatch(0)', 'g')) v:errmsg
let v:errmsg = ''
silent! %s/zzz/\=string(submatch(0, 1))/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', '', '  foo bar foo', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('  foo bar foo', 'zzz', '\=' . 'string(submatch(0, 1))', 'g')) v:errmsg
let v:errmsg = ''
silent! %s/^/\=toupper(submatch(0, 1)[0])/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! 1,2s/foo/\=len(submatch(0))/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', '日本 ünï', 'alpha beta gamma', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
echo string(substitute('last line', 'zzz', '\=' . 'string(submatch(0, 1))', '')) v:errmsg
let v:errmsg = ''
silent! .s/[0-9][0-9]*/\=repeat(submatch(0), 2)/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', 'x1 y22 z333', '', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! s/a/~/
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', 'x', '\=' . '{''k'': submatch(0)}', 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('x1 y22 z333', '$', '\=' . 'toupper(submatch(0))', 'g')) v:errmsg
let v:errmsg = ''
silent! $s/[a-z ]/\=g:n/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['日本 ünï', '', 'last line', 'x1 y22 z333', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(4, 1)
let v:errmsg = ''
silent! s/b/\=['p', 'q']/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['last line', 'x1 y22 z333', '日本 ünï'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! .s/foo/\=string(submatch(0, 1))/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('x1 y22 z333', '^', {m -> string(m)}, 'g')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'last line', '日本 ünï', 'a-b-c', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
echo string(substitute('last line', 'o', function('toupper'), 'g')) v:errmsg
let v:errmsg = ''
silent! $s/[0-9][0-9]*/\=toupper(submatch(0))/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! 1,2s/[0-9][0-9]*/\=line('.')/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'x1 y22 z333'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '$', '\=' . 'g:n', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['alpha beta gamma', 'last line', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
echo string(substitute('last line', '[0-9][0-9]*', '\=' . 'submatch(0) . submatch(0)', '')) v:errmsg
let v:errmsg = ''
silent! .s/^/\=execute('echo 1')/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['  foo bar foo', 'a-b-c', 'alpha beta gamma', '', 'last line'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
silent! $s/^/\=len(submatch(0))/gn
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', 'x1 y22 z333', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(3, 1)
let v:errmsg = ''
silent! %&&
echo string(getline(1, '$')) line('.') g:n v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'x', '\=' . '"a\rb"', '')) v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['a-b-c', '日本 ünï', 'alpha beta gamma'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('abc abc', '^', {m -> m[0] . len(m)}, '')) v:errmsg
let v:errmsg = ''
echo string(substitute('abc abc', 'a', '\=' . '{''k'': submatch(0)}', '')) v:errmsg
let v:errmsg = ''
silent! 1,2s/\n/\=substitute(submatch(0), '[a-z]', '-', 'g')/g
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', '  foo bar foo', 'a-b-c'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(2, 1)
let v:errmsg = ''
echo string(substitute('  foo bar foo', '^', '\=' . 'col(''.'')', 'g')) v:errmsg
let v:errmsg = ''
echo string(substitute('  foo bar foo', 'zzz', '\=' . 'submatch(0) . submatch(0)', 'g')) v:errmsg
let v:errmsg = ''
silent! 1,2s/zzz/\=string(submatch(0, 1))/n
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
set report=0
call setline(1, ['', '  foo bar foo'])
let g:n = 0
function! Cnt()
  let g:n += 1
  return g:n
endfunction
function! F(m)
  return '[' . a:m[0] . ']'
endfunction
function! G(p, m)
  return a:p . a:m[0]
endfunction
call cursor(1, 1)
let v:errmsg = ''
silent! .s/x/\=len(submatch(0))/
echo string(getline(1, '$')) line('.') col('.') g:n v:errmsg
let v:errmsg = ''
silent! s//\=toupper(submatch(0))/g
echo string(getline(1, '$')) line('.') g:n v:errmsg
echo string(submatch(0)) string(submatch(0, 1))
"---
call setline(1, ['abc'])
let v:errmsg = ''
silent! s/b/\=setline(1, 'x')/
echo getline(1, '$') v:errmsg
"---
call setline(1, ['abc', 'def'])
s/b/\=toupper(submatch(0))/
s/e/~/
2&&
echo getline(1, '$')
"---
call setline(1, ['ab', 'cd'])
s/b/X/
s/a/\=submatch(0)/
s/X/~/
echo getline(1, '$')
"---
call setline(1, ['one two', 'three'])
%s/[a-z][a-z]*/\=substitute(submatch(0), 'o', '0', 'g') . (submatch(0) =~ 'e' ? '!' : '')/g
echo getline(1, '$')
"---
call setline(1, ['ab', 'cd', 'ef'])
%s/b\ncd\ne/\=string(submatch(0, 1)) . string(submatch(0))/
echo getline(1, '$')
"---
call setline(1, ['a1', 'b2', 'a3'])
g/a/s/\d/\=submatch(0) * 10/
echo getline(1, '$') line('.') col('.')
"---
call setline(1, ['x', 'y'])
%s/$/\=['1', '2']/
echo getline(1, '$') line('.')
"---
call setline(1, ['abc'])
s/b/\='a\\b' . "\\"/
echo getline(1, '$')
"---
call setline(1, ['a/b'])
s/\//\="|"/
s/a/\=submatch(0)."\/"/
echo getline(1, '$')
"---
echo substitute('aXbXc', 'X', '\=submatch(0) . submatch(1) . string(submatch(0, 1))', 'g')
echo substitute('abc', 'b', {-> submatch(0) . '!'}, '')
echo substitute('abc', 'b', function('toupper'), '')
echo substitute('abc', '', '\=1', 'g')
echo substitute('abc', 'z', '\=Nope()', 'g')
echo substitute('abc', 'b', '\=Nope()', 'g')
echo fnamemodify('a/b.c', ':s?b?\=toupper(submatch(0))?')
