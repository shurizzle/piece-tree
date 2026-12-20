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
