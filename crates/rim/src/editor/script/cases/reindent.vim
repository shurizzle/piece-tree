function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set et sw=2
call setline(1, ['  a', '  b', '  c'])
call cursor(1, 1)
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set et sw=2
call setline(1, ['  a', '  b', '  c'])
call cursor(1, 2)
normal! ==
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set et sw=2
call setline(1, ['a', '  b', '  c', 'd'])
call cursor(1, 1)
normal! 3==
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set et sw=2
call setline(1, ['  a', '  b', '  c', '  d'])
call cursor(1, 2)
normal! Vj=
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set et sw=2
call setline(1, ['  a', '  b', '  c', '  d'])
call cursor(1, 2)
normal! vj=
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set et sw=2
call setline(1, ['  a', '  b', '  c', '  d'])
call cursor(3, 2)
normal! =ip
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set et sw=2
call setline(1, ['  a', '  b', '  c', '  d'])
call cursor(1, 1)
normal! =}
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set et sw=2
call setline(1, ['  a', '', '   ', '  d'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set et sw=2
call setline(1, ['	a', '  b'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set et sw=4
call setline(1, ['	a', '  b'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set noet ts=8 sw=2
call setline(1, ['     a', '        b'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set et sw=2
call setline(1, ['  a', '  b', '  c', '  d'])
normal! gg=G
undo
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set et sw=2
call setline(1, ['  a', '  b'])
setlocal nomodifiable
normal! gg=G
echo St() v:errmsg
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set et sw=2
call setline(1, ['  a', '  b', '  c'])
call cursor(1, 2)
normal! =
echo St() v:errmsg
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set et sw=2
call setline(1, ['  a', '  b', '  c'])
call cursor(1, 2)
normal! 2=
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b', '  c'])
let &equalprg = "sed 's/^/>/'"
call cursor(1, 2)
normal! gg=G
echo St() getreg('=')
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b'])
let &equalprg = "sed 's/^/>/'"
call cursor(2, 1)
normal! ==
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b', '  c'])
let &equalprg = 'cat'
call cursor(1, 1)
normal! Vj=
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b', '  c'])
let &equalprg = "sed '2d'"
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b'])
let &equalprg = 'sed s/^/x/'
echo &equalprg &l:equalprg &g:equalprg
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b'])
setlocal equalprg=sed\ s/^/x/
echo &equalprg &l:equalprg &g:equalprg
setglobal equalprg=sed\ s/^/y/
echo &equalprg &l:equalprg &g:equalprg
setlocal equalprg=
echo &equalprg &l:equalprg &g:equalprg
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a'])
let &equalprg = 'nonexistent_cmd_xyz'
normal! ==
echo St() v:shell_error
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b', '  c'])
let &indentexpr = 'v:lnum * 2'
call cursor(1, 1)
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b', '  c'])
let &indentexpr = 'indent(v:lnum) + 1'
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b', '  c'])
let &indentexpr = 'indent(v:lnum - 1) + 2'
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b'])
function! Ind()
  return v:lnum * 3
endfunction
let &indentexpr = 'Ind()'
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b'])
let g:log = []
let &indentexpr = 'execute("let g:log += [v:lnum, line(\".\"), col(\".\")]") | 3'
call cursor(1, 2)
normal! gg=G
echo St() g:log
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b'])
let &indentexpr = 'v:lnum == 1 ? 5 : -1'
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b'])
let &indentexpr = '"7"'
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b'])
let &indentexpr = 'nosuchfunc()'
normal! gg=G
echo St() v:errmsg
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b'])
let &indentexpr = 'cursor(2, 1) | 3'
call cursor(1, 2)
normal! gg=G
echo St() getpos('.')
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b'])
set noet ts=8 sw=2
let &indentexpr = '5'
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b'])
let &indentexpr = 'setline(1, "changed") | 2'
normal! gg=G
echo St() v:errmsg
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
call setline(1, ['  a', '  b'])
let &indentexpr = '[1]'
normal! gg=G
echo St() v:errmsg
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', 'y;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', 'y;', 'z;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', 'if (y) {', 'z;', '}', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x)', '{', 'y;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['  {', 'a;', '  }'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['	if (x) {', 'y;', '	}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent noet ts=8 sw=2
call setline(1, ['if (x) {', 'y;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int x;', '  y = 2;', 'z;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['  a', '  b', '  c'])
call cursor(2, 2)
normal! ==
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', 'x', '*/'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['  /*', 'x', '*/'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['  /* a', 'b', '*/'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', '/*', ' * a', ' */', 'y;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', '/* a', 'b', '*/', 'y;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', '// a', '// b', 'y;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', 'y; /*', 'z', '*/', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=>4
call setline(1, ['if (x) {', 'y;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=c5
call setline(1, ['if (x) {', '/*', 'x', '*/', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/3
call setline(1, ['if (x) {', '/*', 'x', '*/', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
echo &cindent &cinkeys &cinoptions &cinwords &cinscopedecls
set cindent cinoptions=>2s cinkeys=0} cinscopedecls=public,foo
echo &cindent &cinkeys &cinoptions &cinwords &cinscopedecls
set nocindent
echo &cindent
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['void f()', '{', '  a;', 'x:', '  b;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['a;', 'label:', '  b;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', '  a;', 'label:', '  b;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=L1
call setline(1, ['a;', 'label:', '  b;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=L-2
call setline(1, ['a;', 'label:', '  b;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int x =', '  (int){1, 2};', 'y;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['enum {', '  A,', '  B', '};', 'x;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int a[] =', '{', '  1,', '  2', '};', 'x;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int a,', 'b;', 'x;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['static struct foo', 'bar;', 'x;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['return (int){', '  1,', '  2', '};'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['switch (x) {', 'case 1:', 'y = 2;', 'break;', 'case 2:', 'z = 3;', 'default:', 'w = 4;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=:4,=4,b1
call setline(1, ['switch (x) {', 'case 1:', 'y = 2;', 'break;', 'case 2:', 'z = 3;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=l1
call setline(1, ['switch (x) {', '  case 1:', '    y = 2;', '    break;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['switch (x) {', 'case 1: if (y)', 'z;', 'case 2:', '  if (y)', '    z;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['switch (x) {', 'case 1: {', '  y;', '}', 'case 2:', '  y;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['switch (x) {', 'case 1: a = 1;', 'b = 2;', 'break;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=:2
call setline(1, ['switch (x) {', 'case 1: a = 1;', 'case 2: b = 2;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=g1
call setline(1, ['switch (x) {', '  case 1:', '    a;', '    b;', '  case 2:', '    c;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x)', '  y;', 'else', '  z;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', '  y;', '} else {', '  z;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', '  y;', '}', 'else if (z)', '  w;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x)', '  if (y)', '    z;', '  else', '    w;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', '  if (y) {', '    z;', '  }', '  else', '    w;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['do', '  x++;', 'while (x < 10);', 'y;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['do {', '  x++;', '} while (x < 10);', 'y;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['do', '  x++;', 'while (x <', '       10);', 'y;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (a)', '  b;', 'else', '  c;', 'd;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (a) {', '  b;', '}', 'else', '  c;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['while (x)', '  if (y)', '    z;', 'w;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['for (i = 0; i < n; i++)', '  a[i] = 0;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=}1
call setline(1, ['if (x)', '  a;', 'else', '  b;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=e1
call setline(1, ['if (x)', '{', '  a;', '}', 'else', '{', '  b;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['x = 1 +', '2 +', '3;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['x = foo(', 'a,', 'b);'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=(4
call setline(1, ['x = foo(', 'a,', 'b);'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=(0
call setline(1, ['x = foo(', 'a,', 'b);'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=u2
call setline(1, ['x = foo(', 'a,', 'b);'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=U1
call setline(1, ['x = foo(', 'a,', 'b);'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x &&', 'y)', '  z;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=k1
call setline(1, ['if (x &&', 'y)', '  z;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=w1
call setline(1, ['foo(a,', 'b);'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=W2
call setline(1, ['foo(', 'a,', 'b);'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=m1
call setline(1, ['foo(', 'a,', 'b);'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=M1
call setline(1, ['foo(', 'a,', 'b);'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['foo(', '  a,', '  b);'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['x = [', '1,', '2', '];'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=+2
call setline(1, ['int x =', 'foo +', 'bar;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=c5,C1
call setline(1, ['/*', ' * a', ' */', 'x;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/4
call setline(1, ['/*', ' * a', ' */', 'x;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['// a', '// b', 'x;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['x; // a', '// b', 'y;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['  x;', '    // a', '// b'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 comments=s1:/*,mb:*,ex:*/
call setline(1, ['/*', 'a', '*/'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 comments=s1:/*,mb:*,ex:*/ cino=C1
call setline(1, ['/*', 'a', '*/'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['void f();', 'void g()', '{', '  x;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['void f()', '{', '  x;', '}', 'y;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['void f(int a,', 'int b);'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=p4
call setline(1, ['void f(int a,', 'int b);'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int', 'f()', '{', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=t4
call setline(1, ['int', 'f()', '{', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['void f()', '{', '  int a;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['void f(a, b)', '  int a;', '  int b;', '{', '  x;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int', 'main(int argc,', 'char **argv)', '{', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=f1
call setline(1, ['int main()', '{', '  return 0;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=f2
call setline(1, ['{', 'x;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino={2,}1
call setline(1, ['void f() {', 'x;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=n2
call setline(1, ['void f() {', 'x;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=^2
call setline(1, ['void f() {', 'x;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=e2
call setline(1, ['void f() {', 'x;', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['class A :', '  public B,', '  public C', '{', '  void f();', '};'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', '  public B,', '  public C', '{', '  void f();', '};'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['A::A(int a)', '  : x(a),', '    y(a)', '{', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['namespace N {', 'void f();', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['namespace', 'N {', 'void f();', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=E2
call setline(1, ['extern "C" {', 'void f();', '}'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['class A {', 'public:', '  void f();', 'private:', '  int x;', '};'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=g2,h2
call setline(1, ['class A {', 'public:', '  void f();', '};'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['#if 0', 'x;', '#endif', 'y;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=P2
call setline(1, ['#pragma omp', 'x;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['x;', '#define A 1', 'y;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=#1
call setline(1, ['x;', '#define A 1', 'y;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['x = a ?', 'b :', 'c;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['x;', ']', 'y;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['x = [1,', '2];'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=*2
call setline(1, ['int a = {', '1, 2', '};', 'b;'])
normal! gg=G
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'if (x) {')
call feedkeys("ohello\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'if (x) {')
call feedkeys("o}\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'if (x) {')
call setline(2, '  y;')
call setline(3, '}')
call feedkeys("jOhello\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'if (x) {')
call setline(2, '  y;')
call setline(3, '}')
call feedkeys("jAhello\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x = 1;')
call feedkeys("oif (y)\<CR>z;\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x;')
call feedkeys("o x = 1 +\<CR>2;\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x;')
call feedkeys("o  <C-F>y;\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x;')
call setline(2, '  y;')
call feedkeys("o<C-F>z;\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'if (x) {')
call setline(2, '  y;')
call setline(3, '}')
call feedkeys("i\<CR>\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'void f()')
call setline(2, '{')
call setline(3, '}')
call feedkeys("GxOhello\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'void f()')
call setline(2, '{')
call setline(3, '}')
call feedkeys("Gohello\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x = foo(a);')
call feedkeys("f(a\<CR>\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x = foo(a);')
call feedkeys("f)a\<CR>b;\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x;')
call cursor(1, 1)
call feedkeys("oif\<CR>\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x;')
call feedkeys("oa:\<CR>b;\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x;')
call feedkeys("oaddress:\<CR>b;\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,!^F,o,O,e,0=if
call setline(1, 'x;')
call feedkeys("oif (\<CR>y;\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,!^F,o,O,e,*<Return>
call setline(1, 'if (x)')
call feedkeys("A\<CR>y;\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,!^F,o,O,e,=e~
call setline(1, 'x;')
call feedkeys("oElsE\<CR>\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x;')
call feedkeys("oelse\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'if (a)')
call setline(2, '  x;')
call feedkeys("Goelse\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=:2,=3
call setline(1, 'switch (x) {')
call setline(2, '  case 1:')
call feedkeys("ocase 2:\<CR>y;\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'class A {')
call setline(2, 'public:')
call feedkeys("ovoid f();\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x; // c')
call feedkeys("ohello\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 comments=://
call setline(1, 'x; // c')
call feedkeys("ohello\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 comments=:// formatoptions=ro/
call setline(1, 'x; // c')
call feedkeys("ohello\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x;')
call feedkeys("o/*\<CR> * c\<CR> */\<CR>y;\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x;')
call feedkeys("o// c\<CR>y;\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set indentexpr='v:lnum*2' et sw=2 indentkeys=0{,0},:,0#,!^F,o,O,e
call setline(1, 'x;')
call feedkeys("ohello\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set indentexpr='v:lnum*2' et sw=2 indentkeys=0{,0},:,0#,!^F,o,O,e
call setline(1, 'x;')
call feedkeys("i<C-F>hello\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'if (x) {')
call setline(2, '  y;')
call setline(3, '}')
call feedkeys("jA)<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x = foo(a);')
call feedkeys("f(a)<C-F><Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x = foo(a);')
call feedkeys("f(a)<C-F>b\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'if (x) {')
call setline(2, '  y;')
call setline(3, '}')
call feedkeys("j0i\<C-F>\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,!^F,o,O,e,<Space>
call setline(1, 'x = 1 +')
call feedkeys("A \<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,!^F,o,O,e,0=.
call setline(1, 'x;')
call feedkeys("o.\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,!^F,o,O,e,=en
call setline(1, 'x;')
call feedkeys("oendif\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,!^F,o,O,e,=~IF
call setline(1, 'x;')
call feedkeys("oif (\<CR>\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,!,^F,0o,O,e
call setline(1, 'if (x) {')
call setline(2, '   y;')
call setline(3, '}')
call feedkeys("2GA\<CR>z\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,!,^F,0o,O,e
call setline(1, 'if (x) {')
call setline(2, '   ')
call setline(3, '}')
call feedkeys("2GA\<CR>z\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 fo=r
call setline(1, 'if (x) {')
call setline(2, '   y; // c d')
call setline(3, '}')
call feedkeys("2G$gR\<CR>z\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 fo=r cinkeys=0{,0},0),:,0#,!,^F,O,e
call setline(1, 'if (x) {')
call setline(2, '   y; // c d')
call setline(3, '}')
call feedkeys("2G$gR\<CR>z\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'class A {')
call setline(2, '  ')
call feedkeys("2GApublic::\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,^F,o,O,e,0=endif
call setline(1, 'if (x) {')
call feedkeys("o x endif\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,^F,o,O,e,;
call setline(1, 'if (x) {')
call setline(2, '  y')
call feedkeys("A;\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'if (x) {')
call setline(2, '  )')
call feedkeys("2G2li\<C-F>\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,^F,o,O,e,=foo
call setline(1, 'if (x) {')
call setline(2, '  foo')
call feedkeys("jA\<C-N>\<Esc>", 'xt')
echo St()
