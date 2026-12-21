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
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = ''', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  char c = ''\101'';', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  const char *s = R"abc;', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  const char *s = R"(a)"";', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  const char *s = R"xy( a )xy"";', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int a[] = {', '  x = &y', '  1,', '  2', '};'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int a[] = {', '  x = (1 +', '  2)', '  1', '};'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int a[] = {', '  x = (1', '  2', '};'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int a[] = {', '  x = (1)', '  1', '};'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int a[] = {', '  return {', '  1,', '};'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int a[] = {', '  x =', '  1,', '};'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['switch (x) {', '  case 1', '    y;', '}'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['switch (x) {', '  case 1 // c', '    y;', '}'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['switch (x) {', '  case A::b:', '    y;', '}'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['switch (x) {', '  case "x":', '    y;', '}'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['switch (x) {', '  case 1 /* c */:', '    y;', '}'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['switch (x) {', '  case ''a''::', '    y;', '}'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', 'foo::bar:', '  y;', '}'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', 'x = ''a''; y:', '  z;', '}'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  s = "(";', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  s = "{";', '  x;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'x = foo("(", a);'])
echo cindent(2)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=)0
call setline(1, ['int z;', 'x = foo("(", a);'])
echo cindent(2)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'foo(', '/*', '  a);'])
echo cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', '/*', 'foo(', '*/', '  a);'])
echo cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=)2
call setline(1, ['int z;', '/*', 'foo(', '*/', '  a);'])
echo cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', 'R"(', 'x', ')";', '  target;'])
echo cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['R"(', '/*', 'x', '*/', ')";', '  target;'])
echo cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['x = "*";', '', '  target;'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['x = "R";', '', '  target;'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', 'x = "*";', '', '  target;'])
echo cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', 'foo:', '*/', 'x'])
echo cindent(2)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', '', 'foo:', 'x'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['#if 1', 'foo:', 'x'])
echo cindent(2)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['', '// c', 'foo:', 'x'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['#if 1', 'foo:'])
echo cindent(2)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', '  foo:', '  y;', '}'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=L2
call setline(1, ['if (x) {', '  foo:', '}', 'z;'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  static struct foo bar,', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  struct foo bar,', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  enum E bar,', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  unsigned int x,', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  signed char x,', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  unsigned foo x,', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  static int x,', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  int x,', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x,', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', 'x /* c */ = 1 \', '  2;', '}'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', 'x = /* c */\', '  2;', '}'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', 'x = "s" \', '  2;', '}'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['x = 1', 'y = 2 \', '  3;'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['x;', 'y \', '  3;'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f(int a,', 'int b);', 'x;'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f(int a, // c', 'int b);', 'x;'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f(', '#if 1', 'int a,', '#endif', 'int b);', 'x;'])
echo cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f(a, \', 'int b)', '{', 'x;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f(', 'int a)'])
echo cindent(2)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f(', 'int a'])
echo cindent(2)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f(a,', 'int b) \', 'c;'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() /* c */', '{', 'x;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int', 'f()', '{', 'x;', '}'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['do {', '  x;', '}', 'while (y'])
echo cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['do {', '  x;', '}', 'while (y);'])
echo cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['do {', '  x;', '}', 'while (y); // c'])
echo cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=k1
call setline(1, ['if (x &&', 'y)', '  z;'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=k1
call setline(1, ['for (a &&', 'b)', '  x;'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=k1
call setline(1, ['while (c &&', 'd)', '  y;'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=k1
call setline(1, ['if (', '  a && b)', '  z;'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=E2
call setline(1, ['extern "C" "C" {', 'x;'])
echo cindent(2)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['namespace - {', 'x;'])
echo cindent(2)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['namespace {', 'x;'])
echo cindent(2)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['namespace A:: {', 'x;'])
echo cindent(2)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['namespace :: {', 'x;'])
echo cindent(2)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['namespace inline {', 'x;'])
echo cindent(2)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', 'B(x)', '{', 'x;', '}'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A : B', '{', 'x;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', '  B,', '  C', '{', 'x;', '}'])
echo cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['A::A()', '  : a(1),', '    b(2)', '{', 'x;'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A : B<int,', '  C> {', 'x;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['int x = y ?', '  a : b;', 'x;'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 comments=s1:/*,mb:**,ex:*/
call setline(1, ['/*', '  ** a', '*/', 'x;'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/3 comments=sl:/*,mb:*,ex:*/
call setline(1, ['  /*', '   * a', ' */', 'x;'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/3 comments=sr:/*,mb:*,ex:*/
call setline(1, ['  /*', '   * a', ' */', 'x;'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/3 comments=s-2:/*,mb:*,ex:*/
call setline(1, ['  /*', '   * a', ' */', 'x;'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=c5,C1 comments=s1:/*,mb:*,ex:*/
call setline(1, ['if (x) {', '  /* a', '   b', '  */', '}'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 comments=s1:/*,mb:*,ex:*/
call setline(1, ['/*', '', '  b', '*/'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/3 comments=s1:/*,mb:*,ex2:*/
call setline(1, ['/*', ' * a', ' */', 'x;'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 comments=s-2:/*,mb:*,ex:*/
call setline(1, ['/*', ' * a', ' */', 'x;'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 comments=sr0:/*,mb:*,ex:*/
call setline(1, ['  /*', ' * a', '  */', 'x;'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x;')
call setline(2, 'label')
call feedkeys("2GA::\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x =')
call setline(2, 'label')
call feedkeys("2GA::\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'if (x) {')
call setline(2, '  y')
call feedkeys("2GAa\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,^F,o,O,e,;
call setline(1, 'if (x) {')
call feedkeys("oa\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,^F,o,O,e,<o>
call setline(1, 'if (x) {')
call feedkeys("oo\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,^F,o,O,e,0=endif
call setline(1, 'if (x) {')
call feedkeys("ox endif\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,^F,o,O,e,=foobar
call setline(1, 'if (x) {')
call setline(2, '  foobar;')
call setline(3, '  foo')
call feedkeys("3GA\<C-N>\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,^F,o,O,e,=foobar
call setline(1, 'if (x) {')
call setline(2, '  foobar;')
call setline(3, '  foo')
call feedkeys("3GA\<C-N>\<C-Y>\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,^F,o,O,e,=hÃ©
call setline(1, 'if (x) {')
call setline(2, '  hÃ©llo;')
call setline(3, '  h')
call feedkeys("3GA\<C-N>\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
let &cinkeys = '0{, 0}'
call setline(1, ['if (x) {', '  y'])
call feedkeys("j0Oi}\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
let &cinkeys = '0{, 0}'
call setline(1, ['x;'])
call feedkeys("oX}\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int a[] = {', '  x = &', '  1,', '};'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int a[] = {', '  x = (a', '  1,', '};'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['switch (x) {', '  case 1 /* c', '    y;', '}'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', 'a = (b \', '  c);', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = ''a''', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = ''ab', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = ''a', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = "abc', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = "a\"b";', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = R"(a)";', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = R"x(a)x" R"y(b)y";', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = R"x(a)x""b";', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = "a""b";', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = "a" "b";', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', 'x = "*";', '  y;', '*/'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['x = "R";', '/*', '  y;', '*/'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['x = "R";', '', '/*', '  y;', '*/'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', 'R"(', 'x', ')";', '  y;'])
echo cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', 'R"(', 'x', ')";', '', '  y;'])
echo cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['R"(', '/*', 'x', '*/', ')";', '  y;'])
echo cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['R"(', '/*', 'x', '*/', '', ')";', '  y;'])
echo cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['R"(', '  x', '  y'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'x = foo("(",', '  a);'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=)0
call setline(1, ['int z;', 'x = foo("(",', '  a);'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', '/*', 'x = foo(', '*/', '  a);'])
echo cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=)2
call setline(1, ['int z;', '/*', 'x = foo(', '*/', '  a);'])
echo cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'a = (b) + foo(', '  c);'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', '(a) + foo(', '  b);'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', '(a) + foo() + bar(', '  b);'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'foo(', '  a', ');'])
echo cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'foo(', '  a', ');'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', '(a) + foo() + bar(', '  b);'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['#if 1', '', 'label:', 'x;'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['#if 1', '// c', 'label:', 'x;'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['#if 1', '/*', '', '*/', 'label:'])
echo cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', 'label: // c', '  y;', '}'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', 'label: x;', '  y;', '}'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['#if 1', 'label:', '', 'x;'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=L2
call setline(1, ['if (x) {', '  label:', '  // c', '  y;', '}'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = /* c */ \', '  2;', '}'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = \', '  2;', '}'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = /* c', '  2;', '}'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = // c', '  2;', '}'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = (1 +', '  2);', '}'])
echo cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = (1 +', '  2', '  3);', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = (1', '  2);', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = &', '  1,', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=J1
call setline(1, ['var a = [', '  1,', '  2,', '  3,', '  4', '];'])
echo cindent(3) cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=J1
call setline(1, ['var a = [', '  [', '    1,', '  ],', '];'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=J1
call setline(1, ['var a = [', '  1,', '  // c', '  2', '];'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=J1
call setline(1, ['foo(a,', '  b,', '  c);'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=J1
call setline(1, ['var o = {', '  a: f(1,', '    2),', '  b: 3', '};'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=J1
call setline(1, ['var a = [', '  1,', '  2'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['namespace A', '{', '  x;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['namespace A', '// c', '{', '  x;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['namespace A', '/* c */', '{', '  x;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['namespace A', '#define X', '{', '  x;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['#if 1', 'namespace A', '{', '  x;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=E2
call setline(1, ['extern "C"', '{', '  x;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=E2
call setline(1, ['extern "C++"', '{', '  x;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', '  B', '  x;', '};'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', '  B', '{', '  x;', '}'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A : B {', '  void f()', '  {', '    x;', '  }', '};'])
echo cindent(3) cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', '  B,', '  C', '{', '  void f()', '  {', '  }', '};'])
echo cindent(4) cindent(5) cindent(6) cindent(7) cindent(8)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A : B,', '  C', '  x;'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i0
call setline(1, ['class A :', '  B', '{', '  x;', '}'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=J1
call setline(1, ['var a = [', 'foo(', '  1,', '  2);', '];'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', 'x = 1 \', '  + 2,', '  y;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', 'x = 1 \', '  + 2,', '  3', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', 'x = 1 \', '  + 2,', '  + 3;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  a = foo(', '    1),', '  b;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x)', '{', '  y;', '}'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino={2
call setline(1, ['if (x)', '  {', '  y;', '  }'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=b2
call setline(1, ['switch (x) {', '  case 1:', '    a;', '    break;', '  case 2:', '    b;', '}'])
echo cindent(3) cindent(4) cindent(5) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  if (x)', '    y;', '  else', '    z;', '}'])
echo cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  do {', '    x;', '  } while (y);', '  z;', '}'])
echo cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  do', '    x;', '  while (y);', '  z;', '}'])
echo cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  for (;;) {', '    x;', '  }', '  y;', '}'])
echo cindent(3) cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  while (x)', '  {', '    y;', '  }', '}'])
echo cindent(3) cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = 1 +', '  if (y)', '    z;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  if (y)', '  x = 1 +', '    z;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  a = 1,', '  b = 2,', '  c = 3;', '}'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  a = {', '    1,', '    if (x)', '    2', '  };', '}'])
echo cindent(4) cindent(5) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  a = {', '    1,', '    {', '      2', '    }', '  };', '}'])
echo cindent(4) cindent(5) cindent(6) cindent(7) cindent(8)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  a = {', '    foo(', '      1', '  };', '}'])
echo cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  a = {', '    1 +', '    2', '  };', '}'])
echo cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  a = {', '    1,', '    /*', '    2,', '  };', '}'])
echo cindent(4) cindent(5) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  a = {', '    1,', '#define X', '    2', '  };', '}'])
echo cindent(4) cindent(5) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  a = {', '    foo(1,', '    2)', '  };', '}'])
echo cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  a = {', '    1,', '    2', '  };', '  b;', '}'])
echo cindent(5) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=t3,p4
call setline(1, ['static int', '  f(', '    int a,', '    int b);'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=t3,p4
call setline(1, ['int', 'f(', '  int a,', '  int b)', '{', '}'])
echo cindent(3) cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f(int a,', '  int b,', '  int c);'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f(int a,', '  int b)', '{', '  x;', '}'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f(a', ', b)', '{', 'x;', '}'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f(', '  int a, // c', '  int b)', '{', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f(', '  /* c */', '  int a);'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f(', '  #if 1', '  int a,', '  #endif', '  int b);'])
echo cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', '  a = (b', '  c);'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/3 comments=sr:/*,mb:*,ex:*/
call setline(1, ['  /*', '   * a', ' */', 'x;'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/3 comments=sr:/*,mb:*,ex:*/
call setline(1, ['  /*', '   b', ' */', 'x;'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/3 comments=s-2:/*,mb:*,ex:*/
call setline(1, ['  /*', '   * a', ' */', 'x;'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/3 comments=s-2:/*,mb:*,ex:*/
call setline(1, ['  /*', '   b', ' */', 'x;'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/3 comments=s1:/*,mb:**,ex-2:*/
call setline(1, ['  /*', '  ** a', '  */', 'x;'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/3 comments=s1:/*,mb:**,exr:*/
call setline(1, ['  /*', '  ** a', '  */', 'x;'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/3 comments=s1:<!--,mb:*,ex:-->,s1:/*,mb:*,ex:*/
call setline(1, ['/*', ' * a', ' */', 'x;'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/3 comments=s1:/*,mb:*,ex:*/
call setline(1, ['/*', ' * a', ' */', 'x;'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/3 comments=sl:/*,mb:*,ex:*/
call setline(1, ['  /*', '  * a', '  */', 'x;'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/3 comments=s-2:/*,mb:*,ex:*/
call setline(1, ['  /* a', '   b', ' */', 'x;'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/3 comments=sr:/*,mb:*,ex:*/
call setline(1, ['  /* a', '   b', ' */', 'x;'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=/3 comments=s1:/*,mb:*,ex2:*/
call setline(1, ['/*', ' * a', ' */', 'x;'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = 1', '    2;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 shortmess+=c cinkeys=0{,0},0),:,0#,^F,o,O,e,=foo,0o
call setline(1, 'if (x) {')
call setline(2, '  foo')
call feedkeys("jA\<C-N>\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 shortmess+=c cinkeys=0{,0},0),:,0#,^F,o,O,e,=foo
call setline(1, 'if (x) {')
call setline(2, '  foo  ')
call setline(3, '  foo')
call feedkeys("3GA\<C-N>\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,^F,o,O,e,=hé
call setline(1, 'if (x) {')
call setline(2, '  héllo;')
call setline(3, '  hé')
call feedkeys("3GA\<C-N>\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,^F,o,O,e,=hé
call setline(1, 'if (x) {')
call setline(2, '  héllo;')
call setline(3, '  hé')
call feedkeys("3GA\<C-N>\<C-Y>\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'x;')
call setline(2, 'label')
call feedkeys("2GA::\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'if (x) {')
call setline(2, '  y;')
call setline(3, '  foo')
call feedkeys("3GA::\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, 'if (x) {')
call setline(2, '  y;')
call setline(3, '  foo')
call feedkeys("3GA:\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,^F,o,O,e,=en
call setline(1, 'x;')
call feedkeys("oendif\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cinkeys=0{,0},0),:,0#,^F,o,O,e,=~IF
call setline(1, 'x;')
call feedkeys("oif (\<Esc>", 'xt')
echo St()
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['{ x = &y', '  1,', '  2'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['{ x = (1', '  1,', '  2'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['{ x = (1)', '  1,', '  2'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['{ x = (1) /* c', '  1,', '  2'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['{ x = (1) // c', '  1,', '  2'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', 'a = ''b'':', '  y;', '}'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['switch (x) {', 'case ''a'':', '  y;', '}'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['switch (x) {', 'case 1: case 2:', '  y;', '}'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['switch (x) {', 'label: case 2:', '  y;', '}'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = // c \', '  2;', '}'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = /* \', '  2;', '}'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'int f(', 'int a'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'int f()', 'x;'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z; \', 'int f()', 'x;'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'int f(int a /* c */,', '  int b);', 'x;'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'int f(int a, /* c */', '  int b);', 'x;'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'int f(int a, // c', '  int b);', 'x;'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'int f(int a,', '  // c', '  int b);', 'x;'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=k1
call setline(1, ['(a &&', 'b)', '  z;'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=k1
call setline(1, ['if (a', ' && b)', '  z;'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['do {', '  x;', '} while (y); // c', '  z;'])
echo cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['do {', '  x;', '} while (y;', '  z;'])
echo cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['do {', '  x;', '} while (y', '  z;'])
echo cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['do {', '  x;', '} while (y) /* c */;', '  z;'])
echo cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['do {', '  x;', '} while (y);', '  z;'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x &&', 'y)', '  z;'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['do', '  x;', 'while (y);', 'z;'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', 'B(x),', 'C {', 'x;'])
echo cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', 'B(x) {', '  y;', '};'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', '  B', '{', '  x;', '}'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['void g() {', 'class A :', '  B', '  {', '    x;', '  }', '}'])
echo cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['void g() {', 'class A :', '  B,', '  C', '  {', '    x;', '  }', '}'])
echo cindent(5) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['void g() {', '  class A : B', '  {', '    x;', '  }', '}'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', '  B,', '  C', '  x;', '};'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', '  B', '  void f()', '  {', '    x;', '  }'])
echo cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', '  B', '  {', '    x;', '  }'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', '  B', '  ,', '  C', '{', 'x;'])
echo cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', '  B', '  ;', 'x;'])
echo cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['int f() {', '  class A :', '    B', '    x;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['int f() {', '  class A :', '    B', '    {', '      x;', '    }', '}'])
echo cindent(4) cindent(5) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (a) {', '  if (b) {', '    x;', '  }', '  else', '    y;', '}'])
echo cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (a) {', '  if (b)', '    x;', '  else if (c)', '    y;', '  else', '    z;', '} else {', '  w;', '}'])
echo cindent(4) cindent(6) cindent(8) cindent(10)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (a) {', '  if (b)', '    x;', '  else', '    y;', '} else', '  z;'])
echo cindent(4) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['{', '  else', '  x;'])
echo cindent(2) cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['{', '  if (x)', '    y;', '  do', '    z;', '  while (w);', '  else', '    q;'])
echo cindent(7) cindent(8)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (a) {', '  do {', '    x;', '  } while (b);', '} else {', '  y;', '}'])
echo cindent(5) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (a)', '  x;', 'else', '  if (b)', '    y;', '  else', '    z;'])
echo cindent(3) cindent(4) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (a) {', '  if (b) {', '    x;', '  }', '  else', '    if (c)', '      y;', '    else', '      z;', '}'])
echo cindent(5) cindent(7) cindent(9)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (a) {', '  if (b)', '    x;', '  else', '    if (c)', '      y;', '    else', '      z;', '} else', '  w;'])
echo cindent(4) cindent(7) cindent(9)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['while (a) {', '  do {', '    x;', '  } while (b);', '  if (c)', '    y;', '  else', '    z;', '}'])
echo cindent(6) cindent(7) cindent(8)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', '(a)) bar(', '  b);'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', '(a) + foo() + bar(', '  b);'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'foo(', '  a', ');'])
echo cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'foo(', '  a', ');'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=(2,U1
call setline(1, ['int z;', '(a) + foo(', '  b);'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=(2,u2
call setline(1, ['int z;', '(a) + foo() + bar(', '  b);'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=(2,w1
call setline(1, ['int z;', '(a) + foo(', '  b);'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=(2,W2
call setline(1, ['int z;', '(a) + foo(', '  b);'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=(2,k1
call setline(1, ['int z;', 'if ((a) + foo(', '  b));'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=(0,)
call setline(1, ['int z;', 'a = b + foo(', '  c);'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'foo((a),', '  b);'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'foo(a,', '  bar(b,', '    c));'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'foo(', '  a + b', '  + c);'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'foo(', '  "(",', '  a);'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int z;', 'foo(', '  /* ( */', '  a);'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', 'int a[] = {', '  1,', '  2', '};'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['// c', 'int a[] = {', '  1,', '  2', '};'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['#define X', 'int a[] = {', '  1,', '  2', '};'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['}', 'int a[] = {', '  1,', '  2', '};'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int x = f()', 'int a[] = {', '  1,', '  2', '};'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['foo(a)', 'int a[] = {', '  1,', '  1', '};'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['foo(a) }', 'int a[] = {', '  1,', '  1', '};'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int foo(a)', 'int a[] = {', '  1,', '  1', '};'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f(', 'int a[] = {', '  1,', '  1', '};'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f(int a)', 'int a[] = {', '  1,', '  1', '};'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['#if 1', 'int a[] = {', '  1,', '  2', '};'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['#if 1 \', 'int a[] = {', '  1,', '  2', '};'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int a[] = {', '  1,', '  2,', '  3', '};'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=J1
call setline(1, ['var a = [', '  1,', '  2,', '  3', '];'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=J1
call setline(1, ['var a = [', '  1,', '  2]', '];'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=J1
call setline(1, ['var a = [', '  foo(', '  1,', '  2);', '];'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=J1
call setline(1, ['var a = [', '  foo(', '  1,', '  2)', '];'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=J1
call setline(1, ['var a = [', '  1,', '  // c', '  2', '];'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['/*', 'namespace A', '{', 'x;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['// c', 'namespace A', '{', 'x;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['#if 1', 'namespace A', '{', 'x;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['int x;', 'namespace A', '{', 'x;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['namespace A', '/* c */', '{', 'x;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['namespace A', '// c', '{', 'x;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['namespace A', '', '{', 'x;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['namespace A', 'int y;', '{', 'x;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2
call setline(1, ['namespace A', 'extern "C"', '{', 'x;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2,E2
call setline(1, ['extern "C"', '/* c */', '{', 'x;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=N2,E2
call setline(1, ['namespace A', 'inline namespace B', '{', 'x;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=E2
call setline(1, ['#ifdef __cplusplus', 'extern "C" {', '#endif', 'int f();', '#ifdef __cplusplus', '}', '#endif'])
echo cindent(4) cindent(5) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['if (x) {', 'label: if (y)', '{', '  z;', '}'])
echo cindent(2) cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino={2
call setline(1, ['if (x) {', 'label: if (y)', '  {', '    z;', '  }'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  if (x)', '    y;', '  else', '    if (z)', '      q;', '}'])
echo cindent(4) cindent(5) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  if (x)', '    y;', '  else', '    z;', '}'])
echo cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = 1 +', '  if (y)', '    z;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = 1 +', '  else', '    z;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  if (y)', '  x = 1 +', '    z;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  do', '    x;', '  while (y);', '  z;', '}'])
echo cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  do {', '    x;', '  } while (y);', '  z;', '}'])
echo cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  else', '    x;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  if (y) {', '    x;', '  }', '  else', '    z;', '}'])
echo cindent(5) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  do {', '    x;', '  } while (y);', '  if (z) {', '    q;', '  } else', '    r;', '}'])
echo cindent(6) cindent(7) cindent(8) cindent(9)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  do {', '    x;', '  } while (y);', '  while (z)', '    q;', '}'])
echo cindent(5) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  for (;;) {', '    do', '      x;', '    while (y);', '  }', '}'])
echo cindent(4) cindent(5) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  if (x) {', '    y;', '  }', '  else {', '    z;', '  }', '}'])
echo cindent(5) cindent(6) cindent(7) cindent(8)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  if (x)', '  {', '    y;', '  }', '  else', '  {', '    z;', '  }', '}'])
echo cindent(4) cindent(6) cindent(7) cindent(8)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  foo(', '    1);', '  case 1:', '    y;', '}'])
echo cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  switch (x) {', '    case 1: foo(', '      1);', '    case 2:', '      y;', '  }', '}'])
echo cindent(4) cindent(5) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  foo(', '    1', '  ) {', '    case 1:', '  }', '}'])
echo cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=b2
call setline(1, ['switch (x) {', 'case 1:', '  a;', 'case 2:', '  break;', '}'])
echo cindent(3) cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['switch (x) {', '  case 1:', '    a;', '  case 2:', '    b;', '}'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['switch (x) {', '  case 1:', '  public:', '    b;', '}'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=g1,h2
call setline(1, ['class A {', 'public:', '  class B {', '    x;', '  };', '};'])
echo cindent(3) cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=g1,h2
call setline(1, ['class A {', 'public:', '  x;', '};'])
echo cindent(2) cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  {', '    x;', '  }', '  y;', '}'])
echo cindent(3) cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  switch (x) {', '    case 1:', '      if (y) {', '        z;', '      }', '      break;', '  }', '}'])
echo cindent(4) cindent(5) cindent(6) cindent(7) cindent(8)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['x = "*";', '  target;'])
echo cindent(2)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['x = "R";', '  target;'])
echo cindent(2)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', 'x = "*";', '  target;'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', '/*', '  target;'])
echo cindent(3)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=)2
call setline(1, ['int z;', 'x = foo("(",', '', '  a);'])
echo cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=)1
call setline(1, ['int z;', 'x = foo("(",', '', '  a);'])
echo cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=)2
call setline(1, ['int z;', 'x = /* ( */', '', '  a);'])
echo cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', 'B(x)', '{', 'void f()', '{', 'x;', '}', '};'])
echo cindent(4) cindent(5) cindent(6) cindent(7) cindent(8)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', 'B(x),', 'C {', '  void f();', '};'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  if (a)', '    if (b)', '      x;', '    else', '      y;', '  else', '    z;', '}'])
echo cindent(5) cindent(7) cindent(8)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  if (a)', '    x;', '  else', '    if (b)', '      y;', '    else', '      z;', '}'])
echo cindent(4) cindent(5) cindent(6) cindent(7) cindent(8)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  if (a) {', '    if (b)', '      x;', '    else', '      y;', '  }', '}'])
echo cindent(5) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  if (a)', '    x;', '}', 'else', '  y;'])
echo cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', 'int a[] = {', '  1,', '  2', '};'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', 'int a[] = {', '  1,', '  foo(', '  2', '};'])
echo cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', 'int a[] = {', '  1,', '  foo()', '  2', '};'])
echo cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', 'int a[] = {', '  1,', '  foo() {', '  2', '};'])
echo cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', 'int a[] = {', '  1,', '  foo(a) }', '  2', '};'])
echo cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', 'int a[] = {', '  1,', '  x = 1', '  2', '};'])
echo cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', 'int a[] = {', '  1,', '  x = 1 +', '  2', '};'])
echo cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', 'int a[] = {', '  1,', '  return {', '  2', '};'])
echo cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['/*', '/*', 'namespace A', '{', 'x;', '}'])
echo cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['int f() {', '  class A :', '    B', '    ;', '    x;', '}'])
echo cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', '  B', '  x;', '  y;'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', '  B', 'class C :', '  D', '{', 'x;', '}'])
echo cindent(5) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=i2
call setline(1, ['class A :', '  B', '  void f()', '  {', '  }', '{', 'x;'])
echo cindent(4) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  if (x)', '  y;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = 1 +', '  if (x)', '  y;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  x = 1 +', '  else', '  y;', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  do', '  x;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  else', '  x;', '}'])
echo cindent(3) cindent(4)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  do', '  x;', '  while (y);', '}'])
echo cindent(3) cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2
call setline(1, ['int f() {', '  do {', '    x;', '  } while (y);', '}'])
echo cindent(4) cindent(5)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=J1
call setline(1, ['var o = {', '  a: {', '    b: 1,', '    c: 2', '  },', '  d: 3', '};'])
echo cindent(4) cindent(5) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=J1
call setline(1, ['var a = [', '  1,', '  {', '    b: 2', '  },', '];'])
echo cindent(3) cindent(4) cindent(5) cindent(6)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=J1
call setline(1, ['var a = {', '  b: [', '    1,', '    2', '  ],', '  c: 3', '};'])
echo cindent(4) cindent(5) cindent(6) cindent(7)
"---
function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction
set cindent et sw=2 cino=J1
call setline(1, ['foo(', '  {', '    a: 1,', '    b: 2', '  },', '  3);'])
echo cindent(4) cindent(5) cindent(6)
