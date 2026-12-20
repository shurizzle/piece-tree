function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
set ve=all
echo &ve &l:ve &g:ve
setlocal ve=onemore
echo &ve &l:ve &g:ve
set ve=insert
echo &ve &l:ve &g:ve
setlocal ve=none
echo &ve &l:ve &g:ve
set ve=NONE
echo &ve &l:ve &g:ve
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
set ve=bl
echo &ve
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
set ve=block,insert
echo &ve
set ve+=all
echo &ve
set ve-=insert
echo &ve
set ve=all,
echo &ve
set ve=,all
echo &ve
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
setlocal ve=all
set ve=onemore
echo &ve &l:ve &g:ve
setlocal ve=
echo &ve &l:ve &g:ve
setglobal ve=insert
echo &ve &l:ve &g:ve
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
set ve=all
echo &l:ve
let &l:ve = 'onemore'
echo &ve &l:ve
let &g:ve = 'insert'
echo &ve &l:ve
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abc','abcde',''])
set ve=all
call cursor(1,1)
normal! $
echo St()
normal! j
echo St()
normal! 10l
echo St()
normal! h
echo St()
normal! k
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abc','abcde',''])
set ve=onemore
call cursor(1,1)
normal! $
echo St()
normal! 5l
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abc','abcde',''])
set ve=all
call cursor(1,1)
normal! 3|
echo St()
normal! 10|
echo St()
normal! 0
echo St()
normal! ^
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc", "a\tb", 'abc'])
set ve=all
call cursor(1,1)
normal! 3l
echo St()
normal! h
echo St()
normal! l
echo St()
normal! j
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc", "a\tb", 'abc'])
set ve=onemore
call cursor(1,1)
normal! 12l
echo St()
normal! j
echo St()
normal! h
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abc','abcde',''])
set ve=all
call setpos('.', [0, 1, 2, 2])
echo getpos('.') getcurpos() virtcol('.')
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call cursor([1, 2, 2, 3])
echo getcurpos()
let v = winsaveview() | echo [v.lnum, v.col, v.coladd, v.curswant, v.topline, v.topfill, v.leftcol, v.skipcol]
call cursor(1, 2, 2)
echo getcurpos()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb", 'abcdef'])
set ve=all
call cursor([1, 2, 2, 4])
echo St()
normal! j
echo St()
normal! k
echo St()
normal! $
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abcdef', 'abc', ''])
set ve=all
call cursor(1,2)
normal! 4l
echo St()
normal! 2j
echo St()
normal! gg
echo St()
normal! G
echo St()
normal! gm
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abc', 'abcdefgh', ''])
set ve=all
call cursor(1,1)
normal! 0gm
echo St()
normal! g0
echo St()
normal! g$
echo St()
normal! G
echo St()
normal! gM
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abc', 'abcdefgh', ''])
set ve=onemore
call cursor(1,1)
normal! 2l
echo St()
normal! 3l
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abc', 'abcdefgh', ''])
set ve=all
call cursor(1,2)
execute "normal! waj"
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abc', 'abcdefgh', ''])
set ve=all
call cursor(1,2)
normal! vll
echo St() normalmode()
normal! j
echo St()
normal! $
echo St()
normal! <Esc>
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\u65e5\u00e9\u65e5a\u00e9a"])
set ve=all
call cursor(1, 2)
echo St()
normal! j
echo St()
normal! g$
echo St()
normal! 2k
echo St()
normal! 3h
echo St()
normal! 2l
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["b"])
set ve=block,insert
call cursor(1, 1)
echo St()
normal! l
echo St()
normal! h
echo St()
normal! 3h
echo St()
normal! g$
echo St()
normal! $
echo St()
normal! k
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "\u00e9\u65e5\u00e9b"])
set ve=
call cursor(1, 2)
echo St()
normal! 2l
echo St()
normal! g0
echo St()
normal! |5
echo St()
normal! |5
echo St()
normal! 0
echo St()
normal! |5
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["ba\u00e9b", " b\tab", "a\u00e9", "a\ta"])
set ve=onemore
call cursor(2, 4)
echo St()
normal! |5
echo St()
normal! 2k
echo St()
normal! j
echo St()
normal! j
echo St()
normal! 3j
echo St()
normal! 0
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "bbab", ""])
set ve=all
call cursor(2, 4)
echo St()
normal! 2k
echo St()
normal! g0
echo St()
normal! $
echo St()
normal! $
echo St()
normal! g$
echo St()
normal! $
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [""])
set ve=onemore
call cursor(1, 2)
echo St()
normal! |5
echo St()
normal! |20
echo St()
normal! k
echo St()
normal! G
echo St()
normal! h
echo St()
normal! l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "bba"])
set ve=all
call cursor(2, 1)
echo St()
normal! gg
echo St()
normal! ^
echo St()
normal! 0
echo St()
normal! 3h
echo St()
normal! 0
echo St()
normal! |20
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [" "])
set ve=none
call cursor(1, 2)
echo St()
normal! $
echo St()
normal! $
echo St()
normal! |20
echo St()
normal! gm
echo St()
normal! $
echo St()
normal! 2l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["aac", "b", ""])
set ve=all
call cursor(1, 1)
echo St()
normal! $
echo St()
normal! ^
echo St()
normal! 3h
echo St()
normal! ^
echo St()
normal! l
echo St()
normal! g$
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["b\u65e5aaba\u00e9"])
set ve=
call cursor(1, 1)
echo St()
normal! 2l
echo St()
normal! j
echo St()
normal! k
echo St()
normal! gg
echo St()
normal! $
echo St()
normal! k
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [""])
set ve=block,insert
call cursor(1, 2)
echo St()
normal! 3j
echo St()
normal! 5|
echo St()
normal! 2k
echo St()
normal! |5
echo St()
normal! 0
echo St()
normal! 5|
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\t\t aa", "afbeaeb", "a b \tab", ""])
set ve=block,insert
call cursor(3, 2)
echo St()
normal! ^
echo St()
normal! ^
echo St()
normal! 5|
echo St()
normal! gg
echo St()
normal! |20
echo St()
normal! 3j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "\u65e5\u00e9"])
set ve=all,onemore
call cursor(1, 1)
echo St()
normal! l
echo St()
normal! l
echo St()
normal! l
echo St()
normal! 2k
echo St()
normal! 3j
echo St()
normal! 3h
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [" b\ta b ", "\u00e9b\u65e5\u65e5bab", "\u65e5ba\u00e9\u65e5a\u00e9", ""])
set ve=onemore
call cursor(4, 1)
echo St()
normal! 3h
echo St()
normal! $
echo St()
normal! gm
echo St()
normal! |5
echo St()
normal! 3h
echo St()
normal! |20
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["aa", "", "", "a\t"])
set ve=none
call cursor(3, 1)
echo St()
normal! gg
echo St()
normal! ^
echo St()
normal! |5
echo St()
normal! 3j
echo St()
normal! $
echo St()
normal! 5|
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\u65e5", "ab\u65e5ab\u65e5a", "aa\tab", ""])
set ve=insert
call cursor(1, 2)
echo St()
normal! $
echo St()
normal! $
echo St()
normal! j
echo St()
normal! $
echo St()
normal! ^
echo St()
normal! gm
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\t\ta", ""])
set ve=
call cursor(1, 3)
echo St()
normal! 5|
echo St()
normal! $
echo St()
normal! k
echo St()
normal! 3h
echo St()
normal! k
echo St()
normal! l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [" aa", "   b"])
set ve=onemore
call cursor(2, 5)
echo St()
normal! |20
echo St()
normal! $
echo St()
normal! G
echo St()
normal! g$
echo St()
normal! k
echo St()
normal! gg
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["aabba\u65e5", ""])
set ve=all
call cursor(1, 7)
echo St()
normal! |20
echo St()
normal! 3h
echo St()
normal! ^
echo St()
normal! j
echo St()
normal! g0
echo St()
normal! |5
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [" \taab\t", "b", "bfbe"])
set ve=
call cursor(1, 3)
echo St()
normal! g0
echo St()
normal! 3h
echo St()
normal! h
echo St()
normal! 5|
echo St()
normal! j
echo St()
normal! h
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["ba\t ", "cfbc"])
set ve=none
call cursor(1, 1)
echo St()
normal! g0
echo St()
normal! j
echo St()
normal! $
echo St()
normal! |20
echo St()
normal! g$
echo St()
normal! g$
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "b", "b"])
set ve=all
call cursor(1, 1)
echo St()
normal! G
echo St()
normal! 0
echo St()
normal! 2l
echo St()
normal! l
echo St()
normal! |5
echo St()
normal! h
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["fabb", "bebfdad", "cbebaa", ""])
set ve=all
call cursor(2, 5)
echo St()
normal! 2k
echo St()
normal! $
echo St()
normal! l
echo St()
normal! 2l
echo St()
normal! l
echo St()
normal! 0
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["cba", ""])
set ve=block,insert
call cursor(1, 4)
echo St()
normal! 2l
echo St()
normal! h
echo St()
normal! |20
echo St()
normal! 5|
echo St()
normal! |5
echo St()
normal! g0
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [""])
set ve=all,onemore
call cursor(1, 2)
echo St()
normal! 3j
echo St()
normal! gm
echo St()
normal! |20
echo St()
normal! |20
echo St()
normal! $
echo St()
normal! 0
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["ba\u00e9b\u65e5", "\u65e5\u00e9b", "", "aa"])
set ve=insert
call cursor(2, 2)
echo St()
normal! gm
echo St()
normal! g$
echo St()
normal! ^
echo St()
normal! k
echo St()
normal! gg
echo St()
normal! g0
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a"])
set ve=block,insert
call cursor(1, 1)
echo St()
normal! 0
echo St()
normal! g0
echo St()
normal! h
echo St()
normal! l
echo St()
normal! gg
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["b\u65e5"])
set ve=none
call cursor(1, 1)
echo St()
normal! gm
echo St()
normal! 0
echo St()
normal! j
echo St()
normal! gm
echo St()
normal! 2k
echo St()
normal! 3h
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "a\t \taaa", ""])
set ve=all,onemore
call cursor(3, 1)
echo St()
normal! l
echo St()
normal! ^
echo St()
normal! $
echo St()
normal! k
echo St()
normal! $
echo St()
normal! 3j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\u65e5a\u00e9\u65e5\u00e9\u65e5", "\t \t\ta", "\u00e9ba\u65e5b\u00e9"])
set ve=block
call cursor(1, 4)
echo St()
normal! k
echo St()
normal! g$
echo St()
normal! h
echo St()
normal! $
echo St()
normal! 3j
echo St()
normal! $
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["bb\u65e5", "\t\tba", "aa\u65e5a\u65e5b"])
set ve=onemore
call cursor(3, 2)
echo St()
normal! l
echo St()
normal! $
echo St()
normal! $
echo St()
normal! l
echo St()
normal! 3j
echo St()
normal! ^
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["b  ab", "eabc", "\t  "])
set ve=block
call cursor(1, 1)
echo St()
normal! k
echo St()
normal! 3h
echo St()
normal! g$
echo St()
normal! 3j
echo St()
normal! k
echo St()
normal! ^
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", ""])
set ve=all
call cursor(1, 1)
echo St()
normal! k
echo St()
normal! gm
echo St()
normal! $
echo St()
normal! |20
echo St()
normal! G
echo St()
normal! k
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "\u00e9baab\u65e5"])
set ve=
call cursor(1, 1)
echo St()
normal! 3j
echo St()
normal! $
echo St()
normal! l
echo St()
normal! ^
echo St()
normal! l
echo St()
normal! l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["bba\t"])
set ve=onemore
call cursor(1, 1)
echo St()
normal! gm
echo St()
normal! gg
echo St()
normal! 2l
echo St()
normal! l
echo St()
normal! h
echo St()
normal! g0
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\u65e5b\u00e9b", "", "fef", "b\u00e9\u00e9bb"])
set ve=all,onemore
call cursor(3, 2)
echo St()
normal! 3j
echo St()
normal! G
echo St()
normal! h
echo St()
normal! l
echo St()
normal! g0
echo St()
normal! 2k
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\u65e5a\u65e5\u65e5\u00e9\u65e5\u00e9", "a", "", "dcba"])
set ve=all
call cursor(1, 4)
echo St()
normal! |20
echo St()
normal! $
echo St()
normal! h
echo St()
normal! g$
echo St()
normal! G
echo St()
normal! 0
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["bdeffed", "", "a", "\u00e9\u65e5aaa\u00e9"])
set ve=block
call cursor(1, 3)
echo St()
normal! g0
echo St()
normal! |20
echo St()
normal! $
echo St()
normal! ^
echo St()
normal! j
echo St()
normal! l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [""])
set ve=block
call cursor(1, 1)
echo St()
normal! j
echo St()
normal! 3h
echo St()
normal! $
echo St()
normal! j
echo St()
normal! 2k
echo St()
normal! l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["f", "aeafff"])
set ve=insert
call cursor(1, 1)
echo St()
normal! 3h
echo St()
normal! l
echo St()
normal! h
echo St()
normal! 3h
echo St()
normal! G
echo St()
normal! 3h
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "ebffbae", "", "bb  b"])
set ve=none
call cursor(2, 5)
echo St()
normal! 3h
echo St()
normal! |5
echo St()
normal! $
echo St()
normal! 0
echo St()
normal! ^
echo St()
normal! gm
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "dda", "afdacb", ""])
set ve=block
call cursor(3, 1)
echo St()
normal! 5|
echo St()
normal! gm
echo St()
normal! |20
echo St()
normal! 2k
echo St()
normal! $
echo St()
normal! 3j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["ad", ""])
set ve=
call cursor(2, 1)
echo St()
normal! 5|
echo St()
normal! j
echo St()
normal! 2k
echo St()
normal! gm
echo St()
normal! k
echo St()
normal! g$
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\u65e5\u65e5"])
set ve=all
call cursor(1, 2)
echo St()
normal! gm
echo St()
normal! 3j
echo St()
normal! gg
echo St()
normal! k
echo St()
normal! h
echo St()
normal! gg
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\u65e5b"])
set ve=all
call cursor(1, 1)
echo St()
normal! 2l
echo St()
normal! l
echo St()
normal! 2l
echo St()
normal! l
echo St()
normal! ^
echo St()
normal! l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tbab a", "", "  ", "\u65e5ab"])
set ve=all
call cursor(1, 6)
echo St()
normal! g0
echo St()
normal! ^
echo St()
normal! 2k
echo St()
normal! 3j
echo St()
normal! 5|
echo St()
normal! 2l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["aaa\u00e9", "\u65e5\u00e9\u00e9b\u00e9", "efe"])
set ve=onemore
call cursor(2, 1)
echo St()
normal! 5|
echo St()
normal! ^
echo St()
normal! l
echo St()
normal! 3h
echo St()
normal! $
echo St()
normal! l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["bb", "cdff"])
set ve=onemore
call cursor(2, 3)
echo St()
normal! j
echo St()
normal! gg
echo St()
normal! 2l
echo St()
normal! l
echo St()
normal! 2k
echo St()
normal! 3j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["caafae", "", "d", "bfcf"])
set ve=onemore
call cursor(1, 4)
echo St()
normal! G
echo St()
normal! g0
echo St()
normal! g0
echo St()
normal! 3j
echo St()
normal! |5
echo St()
normal! g$
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["bbfd", "c", "b\u65e5aa"])
set ve=all,onemore
call cursor(2, 1)
echo St()
normal! 2l
echo St()
normal! g$
echo St()
normal! g0
echo St()
normal! ^
echo St()
normal! $
echo St()
normal! l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["b\t"])
set ve=
call cursor(1, 3)
echo St()
normal! k
echo St()
normal! $
echo St()
normal! ^
echo St()
normal! gg
echo St()
normal! l
echo St()
normal! G
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\u65e5\u00e9", "b  ", "beca", "a"])
set ve=block,insert
call cursor(1, 3)
echo St()
normal! l
echo St()
normal! 2k
echo St()
normal! l
echo St()
normal! k
echo St()
normal! ^
echo St()
normal! $
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tb"])
set ve=insert
call cursor(1, 3)
echo St()
normal! ^
echo St()
normal! 2l
echo St()
normal! 3h
echo St()
normal! j
echo St()
normal! |5
echo St()
normal! 5|
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["bdadbd", "\t\t", "deccbe", "a  "])
set ve=insert
call cursor(4, 3)
echo St()
normal! g0
echo St()
normal! 0
echo St()
normal! h
echo St()
normal! $
echo St()
normal! ^
echo St()
normal! 2k
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", " b  "])
set ve=block
call cursor(2, 5)
echo St()
normal! |20
echo St()
normal! 2k
echo St()
normal! l
echo St()
normal! ^
echo St()
normal! l
echo St()
normal! ^
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\t \ta", "\u00e9aaa", "", "a\u65e5\u00e9b"])
set ve=block,insert
call cursor(4, 3)
echo St()
normal! |20
echo St()
normal! h
echo St()
normal! gg
echo St()
normal! 3h
echo St()
normal! 5|
echo St()
normal! 2k
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "\u65e5\u00e9\u00e9\u65e5aa", "", "    \t\t"])
set ve=none
call cursor(2, 5)
echo St()
normal! 0
echo St()
normal! ^
echo St()
normal! h
echo St()
normal! gg
echo St()
normal! k
echo St()
normal! 3h
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["bb", "\t\tb\ta ", "\u65e5", ""])
set ve=all,onemore
call cursor(4, 1)
echo St()
normal! k
echo St()
normal! l
echo St()
normal! gg
echo St()
normal! h
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [""])
set ve=all
call cursor(1, 1)
echo St()
normal! 2k
echo St()
normal! 0
echo St()
normal! j
echo St()
normal! l
echo St()
normal! 2k
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["ef", ""])
set ve=block
call cursor(1, 1)
echo St()
normal! 3j
echo St()
normal! gm
echo St()
normal! j
echo St()
normal! 5|
echo St()
normal! j
echo St()
normal! l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "\u65e5\u00e9bb"])
set ve=insert
call cursor(1, 2)
echo St()
normal! l
echo St()
normal! |20
echo St()
normal! 3j
echo St()
normal! k
echo St()
normal! 3j
echo St()
normal! ^
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "\taa"])
set ve=block
call cursor(1, 2)
echo St()
normal! 2k
echo St()
normal! $
echo St()
normal! |20
echo St()
normal! 0
echo St()
normal! G
echo St()
normal! l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a", "", "dfeaea", ""])
set ve=insert
call cursor(4, 1)
echo St()
normal! $
echo St()
normal! 3j
echo St()
normal! 0
echo St()
normal! 2k
echo St()
normal! k
echo St()
normal! 5|
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["becbacd"])
set ve=block
call cursor(1, 6)
echo St()
normal! G
echo St()
normal! g0
echo St()
normal! $
echo St()
normal! $
echo St()
normal! k
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\t a\t", "bb\u65e5bb"])
set ve=block,insert
call cursor(2, 5)
echo St()
normal! l
echo St()
normal! gm
echo St()
normal! $
echo St()
normal! $
echo St()
normal! j
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["bbb \t", "", " baa"])
set ve=block
call cursor(3, 1)
echo St()
normal! 3h
echo St()
normal! g$
echo St()
normal! $
echo St()
normal! l
echo St()
normal! gg
echo St()
normal! g$
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "aa\u00e9a\u00e9", "ececf", " b"])
set ve=all
call cursor(3, 2)
echo St()
normal! 5|
echo St()
normal! 5|
echo St()
normal! 3h
echo St()
normal! $
echo St()
normal! h
echo St()
normal! l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a", "feaee", ""])
set ve=none
call cursor(1, 1)
echo St()
normal! $
echo St()
normal! $
echo St()
normal! 5|
echo St()
normal! j
echo St()
normal! j
echo St()
normal! 3h
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\t   a", "", "edd"])
set ve=
call cursor(2, 2)
echo St()
normal! |20
echo St()
normal! 3h
echo St()
normal! 3h
echo St()
normal! k
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["bcc", "", "caaadca"])
set ve=all
call cursor(1, 3)
echo St()
normal! 0
echo St()
normal! |5
echo St()
normal! 2l
echo St()
normal! 3h
echo St()
normal! j
echo St()
normal! $
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "\u00e9a", "b\u00e9"])
set ve=insert
call cursor(1, 1)
echo St()
normal! j
echo St()
normal! 0
echo St()
normal! G
echo St()
normal! |20
echo St()
normal! 0
echo St()
normal! 3j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "", "", "\u00e9\u65e5\u65e5\u65e5\u00e9"])
set ve=all,onemore
call cursor(2, 2)
echo St()
normal! 0
echo St()
normal! ^
echo St()
normal! h
echo St()
normal! 5|
echo St()
normal! gg
echo St()
normal! h
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "a b  b", ""])
set ve=onemore
call cursor(2, 5)
echo St()
normal! 5|
echo St()
normal! l
echo St()
normal! $
echo St()
normal! ^
echo St()
normal! j
echo St()
normal! |5
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "", " a aa\t", ""])
set ve=all
call cursor(3, 5)
echo St()
normal! h
echo St()
normal! 3j
echo St()
normal! $
echo St()
normal! |20
echo St()
normal! $
echo St()
normal! |20
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["afdacc", ""])
set ve=onemore
call cursor(1, 4)
echo St()
normal! $
echo St()
normal! gg
echo St()
normal! 3h
echo St()
normal! l
echo St()
normal! h
echo St()
normal! g$
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["fecaeb", " abb "])
set ve=block
call cursor(1, 2)
echo St()
normal! $
echo St()
normal! k
echo St()
normal! $
echo St()
normal! j
echo St()
normal! 2l
echo St()
normal! 2k
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\u00e9\u65e5a", "a\tb", ""])
set ve=all,onemore
call cursor(3, 1)
echo St()
normal! ^
echo St()
normal! g$
echo St()
normal! |20
echo St()
normal! 3h
echo St()
normal! 0
echo St()
normal! 3j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [" b\tba", "", ""])
set ve=block,insert
call cursor(1, 3)
echo St()
normal! $
echo St()
normal! 3j
echo St()
normal! 2l
echo St()
normal! 2l
echo St()
normal! gg
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [" bbb", "\u65e5aaa", ""])
set ve=
call cursor(3, 2)
echo St()
normal! 2l
echo St()
normal! j
echo St()
normal! 3j
echo St()
normal! |5
echo St()
normal! k
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["  "])
set ve=
call cursor(1, 1)
echo St()
normal! gg
echo St()
normal! ^
echo St()
normal! $
echo St()
normal! gm
echo St()
normal! |20
echo St()
normal! g0
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "da", "", "a "])
set ve=all
call cursor(3, 1)
echo St()
normal! 2k
echo St()
normal! h
echo St()
normal! l
echo St()
normal! l
echo St()
normal! 0
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["acccacf", " bb"])
set ve=insert
call cursor(1, 7)
echo St()
normal! g$
echo St()
normal! k
echo St()
normal! ^
echo St()
normal! |20
echo St()
normal! gg
echo St()
normal! G
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["faddb"])
set ve=block,insert
call cursor(1, 6)
echo St()
normal! 3h
echo St()
normal! 3j
echo St()
normal! 2k
echo St()
normal! G
echo St()
normal! 3j
echo St()
normal! 3j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["b\t"])
set ve=
call cursor(1, 2)
echo St()
normal! l
echo St()
normal! gm
echo St()
normal! G
echo St()
normal! G
echo St()
normal! k
echo St()
normal! $
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["efcfdf"])
set ve=block,insert
call cursor(1, 6)
echo St()
normal! |20
echo St()
normal! g$
echo St()
normal! j
echo St()
normal! 2l
echo St()
normal! gm
echo St()
normal! |20
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["d", "bddc", "aba\u00e9b\u00e9\u00e9"])
set ve=none
call cursor(2, 1)
echo St()
normal! h
echo St()
normal! 3h
echo St()
normal! 3h
echo St()
normal! |5
echo St()
normal! k
echo St()
normal! k
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "", "fbeccfe", "ba b"])
set ve=block
call cursor(4, 5)
echo St()
normal! 3h
echo St()
normal! 2k
echo St()
normal! j
echo St()
normal! 2l
echo St()
normal! 2k
echo St()
normal! gg
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a "])
set ve=block
call cursor(1, 1)
echo St()
normal! g0
echo St()
normal! j
echo St()
normal! $
echo St()
normal! j
echo St()
normal! |20
echo St()
normal! $
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [""])
set ve=block,insert
call cursor(1, 2)
echo St()
normal! 3h
echo St()
normal! gm
echo St()
normal! l
echo St()
normal! |5
echo St()
normal! 2l
echo St()
normal! $
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "ebcfca"])
set ve=block
call cursor(1, 2)
echo St()
normal! j
echo St()
normal! 3j
echo St()
normal! |20
echo St()
normal! $
echo St()
normal! j
echo St()
normal! |5
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [" bab ab", "b\u00e9\u65e5a\u65e5", "bbbcf", ""])
set ve=block,insert
call cursor(4, 1)
echo St()
normal! 2l
echo St()
normal! 5|
echo St()
normal! gg
echo St()
normal! 3j
echo St()
normal! 3h
echo St()
normal! $
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "efff"])
set ve=block,insert
call cursor(2, 1)
echo St()
normal! g$
echo St()
normal! k
echo St()
normal! 2l
echo St()
normal! $
echo St()
normal! k
echo St()
normal! 2k
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [""])
set ve=block
call cursor(1, 2)
echo St()
normal! $
echo St()
normal! $
echo St()
normal! l
echo St()
normal! G
echo St()
normal! gm
echo St()
normal! 5|
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["c", "a "])
set ve=
call cursor(1, 1)
echo St()
normal! gm
echo St()
normal! 2k
echo St()
normal! l
echo St()
normal! l
echo St()
normal! 0
echo St()
normal! 2k
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\u00e9\u00e9\u00e9a"])
set ve=none
call cursor(1, 3)
echo St()
normal! l
echo St()
normal! l
echo St()
normal! ^
echo St()
normal! 0
echo St()
normal! g0
echo St()
normal! gm
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "bcdecfc", ""])
set ve=all
call cursor(3, 2)
echo St()
normal! h
echo St()
normal! gg
echo St()
normal! 3j
echo St()
normal! 5|
echo St()
normal! l
echo St()
normal! l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "", "aab\t\t"])
set ve=block
call cursor(3, 1)
echo St()
normal! $
echo St()
normal! 2l
echo St()
normal! gm
echo St()
normal! |5
echo St()
normal! 0
echo St()
normal! |20
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\u00e9\u00e9"])
set ve=insert
call cursor(1, 1)
echo St()
normal! 2l
echo St()
normal! ^
echo St()
normal! j
echo St()
normal! gg
echo St()
normal! h
echo St()
normal! ^
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["ba\u00e9abbb", "", "\u00e9\u00e9", "d"])
set ve=none
call cursor(1, 8)
echo St()
normal! $
echo St()
normal! 2l
echo St()
normal! g$
echo St()
normal! 2l
echo St()
normal! l
echo St()
normal! g0
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\u00e9\u00e9", "effccaa", "cfaea"])
set ve=insert
call cursor(3, 5)
echo St()
normal! |5
echo St()
normal! 2l
echo St()
normal! |5
echo St()
normal! l
echo St()
normal! $
echo St()
normal! ^
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["b a   ", "b\u65e5\u65e5b", "\taa"])
set ve=
call cursor(2, 4)
echo St()
normal! 3j
echo St()
normal! gm
echo St()
normal! k
echo St()
normal! |20
echo St()
normal! 5|
echo St()
normal! gm
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tba ", ""])
set ve=onemore
call cursor(2, 2)
echo St()
normal! g0
echo St()
normal! ^
echo St()
normal! ^
echo St()
normal! g0
echo St()
normal! j
echo St()
normal! $
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [" ba", "acafffa", "a", "fcccbff"])
set ve=insert
call cursor(3, 2)
echo St()
normal! $
echo St()
normal! G
echo St()
normal! j
echo St()
normal! g$
echo St()
normal! h
echo St()
normal! 3h
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["fd", "", "", "\u65e5\u00e9a"])
set ve=all,onemore
call cursor(1, 2)
echo St()
normal! $
echo St()
normal! g0
echo St()
normal! l
echo St()
normal! j
echo St()
normal! j
echo St()
normal! gm
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abb\ta"])
set ve=all,onemore
call cursor(1, 5)
echo St()
normal! |20
echo St()
normal! k
echo St()
normal! 3h
echo St()
normal! h
echo St()
normal! 3h
echo St()
normal! G
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", ""])
set ve=insert
call cursor(1, 1)
echo St()
normal! g0
echo St()
normal! 0
echo St()
normal! 0
echo St()
normal! |20
echo St()
normal! h
echo St()
normal! 3h
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\t\t\t", "", "baeff", "\t\t"])
set ve=
call cursor(2, 1)
echo St()
normal! h
echo St()
normal! G
echo St()
normal! h
echo St()
normal! |20
echo St()
normal! g0
echo St()
normal! g$
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["b\tb\t", "bbb\u00e9"])
set ve=
call cursor(2, 1)
echo St()
normal! gg
echo St()
normal! ^
echo St()
normal! $
echo St()
normal! 3j
echo St()
normal! 5|
echo St()
normal! |20
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["d"])
set ve=onemore
call cursor(1, 2)
echo St()
normal! l
echo St()
normal! l
echo St()
normal! |5
echo St()
normal! 2k
echo St()
normal! 2k
echo St()
normal! $
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\u65e5b\u00e9b\u65e5\u65e5", "bf", "dddbcce", " aa"])
set ve=insert
call cursor(4, 3)
echo St()
normal! |5
echo St()
normal! ^
echo St()
normal! |5
echo St()
normal! 3j
echo St()
normal! $
echo St()
normal! |20
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "ff"])
set ve=
call cursor(2, 2)
echo St()
normal! j
echo St()
normal! j
echo St()
normal! $
echo St()
normal! g$
echo St()
normal! G
echo St()
normal! 5|
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["ce", "bed", ""])
set ve=all
call cursor(2, 3)
echo St()
normal! 3h
echo St()
normal! 5|
echo St()
normal! gm
echo St()
normal! |20
echo St()
normal! g$
echo St()
normal! 0
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [""])
set ve=onemore
call cursor(1, 2)
echo St()
normal! $
echo St()
normal! j
echo St()
normal! 3h
echo St()
normal! g$
echo St()
normal! k
echo St()
normal! 2k
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["cfaefbe"])
set ve=none
call cursor(1, 4)
echo St()
normal! gm
echo St()
normal! $
echo St()
normal! g0
echo St()
normal! j
echo St()
normal! |20
echo St()
normal! l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["ee", "de"])
set ve=onemore
call cursor(1, 1)
echo St()
normal! 0
echo St()
normal! l
echo St()
normal! gm
echo St()
normal! j
echo St()
normal! 0
echo St()
normal! 3h
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "\u00e9\u00e9\u00e9", "", "\u00e9aa"])
set ve=none
call cursor(4, 3)
echo St()
normal! j
echo St()
normal! G
echo St()
normal! k
echo St()
normal! |20
echo St()
normal! |5
echo St()
normal! |20
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "\u65e5\u65e5a"])
set ve=onemore
call cursor(2, 1)
echo St()
normal! $
echo St()
normal! |5
echo St()
normal! 2k
echo St()
normal! g$
echo St()
normal! gm
echo St()
normal! 2l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tbbaa", "\u65e5\u65e5\u00e9aa\u65e5a", ""])
set ve=onemore
call cursor(1, 1)
echo St()
normal! j
echo St()
normal! $
echo St()
normal! |5
echo St()
normal! G
echo St()
normal! G
echo St()
normal! 3h
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "", ""])
set ve=all
call cursor(3, 1)
echo St()
normal! l
echo St()
normal! 3j
echo St()
normal! h
echo St()
normal! gm
echo St()
normal! 3j
echo St()
normal! 2k
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "b\t", ""])
set ve=onemore
call cursor(3, 1)
echo St()
normal! $
echo St()
normal! g0
echo St()
normal! gg
echo St()
normal! 2k
echo St()
normal! ^
echo St()
normal! l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["ba\u00e9\u00e9\u65e5"])
set ve=none
call cursor(1, 4)
echo St()
normal! 2l
echo St()
normal! g$
echo St()
normal! k
echo St()
normal! j
echo St()
normal! h
echo St()
normal! l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\t\t\t\t  ", "\u00e9aab\u65e5a\u65e5", "", "\u65e5\u65e5aaaa\u65e5"])
set ve=onemore
call cursor(1, 1)
echo St()
normal! 2k
echo St()
normal! k
echo St()
normal! g$
echo St()
normal! 3j
echo St()
normal! h
echo St()
normal! 3j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["ba\u65e5\u00e9\u65e5"])
set ve=all,onemore
call cursor(1, 5)
echo St()
normal! gg
echo St()
normal! G
echo St()
normal! gg
echo St()
normal! $
echo St()
normal! l
echo St()
normal! ^
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "", "\t"])
set ve=all
call cursor(2, 1)
echo St()
normal! k
echo St()
normal! 5|
echo St()
normal! 3j
echo St()
normal! ^
echo St()
normal! |20
echo St()
normal! k
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [""])
set ve=all
call cursor(1, 1)
echo St()
normal! $
echo St()
normal! h
echo St()
normal! j
echo St()
normal! gg
echo St()
normal! g$
echo St()
normal! 2l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["aab\ta\t", "\u65e5babaa"])
set ve=onemore
call cursor(1, 7)
echo St()
normal! ^
echo St()
normal! g$
echo St()
normal! 2k
echo St()
normal! $
echo St()
normal! 0
echo St()
normal! l
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["e"])
set ve=none
call cursor(1, 2)
echo St()
normal! h
echo St()
normal! h
echo St()
normal! k
echo St()
normal! l
echo St()
normal! j
echo St()
normal! h
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "b"])
set ve=block,insert
call cursor(1, 1)
echo St()
normal! 3h
echo St()
normal! gg
echo St()
normal! j
echo St()
normal! G
echo St()
normal! 3j
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["cfdb", ""])
set ve=block,insert
call cursor(2, 2)
echo St()
normal! $
echo St()
normal! 3j
echo St()
normal! g$
echo St()
normal! 0
echo St()
normal! 3j
echo St()
normal! gm
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "b   \t"])
set ve=onemore
call cursor(1, 2)
echo St()
normal! g0
echo St()
normal! k
echo St()
normal! j
echo St()
normal! l
echo St()
normal! G
echo St()
normal! g$
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [" ", "e\tf"])
set ve=
call cursor([1, 2, 0])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abbb", "b\t"])
set ve=onemore
call setpos('.', [0, 2, 3, 0])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["aa", "bfeb"])
set ve=onemore
call cursor([2, 5, 2])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["ebf\t", "fa e b"])
set ve=
call setpos('.', [0, 2, 3, 0])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\t\tab", "ad"])
set ve=
call setpos('.', [0, 1, 4, 1])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, [" ead", "ea"])
set ve=all
call setpos('.', [0, 1, 5, 4])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["c b fe", "fcddb"])
set ve=onemore
call winrestview({'lnum': 1, 'col': 0, 'coladd': 0})
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["e d", "abc"])
set ve=
call setpos('.', [0, 1, 4, 1])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abc"])
set ve=
call setpos('.', [0, 2, 4, 0])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["be \t", "abc"])
set ve=all
call setpos('.', [0, 1, 2, 2])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\te", "abc"])
set ve=
call setpos('.', [0, 1, 3, 0])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["fcd\t", "cbf e"])
set ve=all
call cursor([1, 3, 1])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\t e", "bfec\t"])
set ve=all
call setpos('.', [0, 2, 6, 0])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["db\t\t", " f"])
set ve=onemore
call setpos('.', [0, 1, 1, 0])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["ce", "bfc a"])
set ve=all
call winrestview({'lnum': 2, 'col': 1, 'coladd': 0})
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["aacb", "dfd d"])
set ve=all
call setpos('.', [0, 2, 2, 4])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["e", "bf \tdb"])
set ve=onemore
call winrestview({'lnum': 1, 'col': 1, 'coladd': 4})
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "\tda"])
set ve=onemore
call cursor([1, 2, 0])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["cf\tae", "cbecbe"])
set ve=all
call winrestview({'lnum': 1, 'col': 2, 'coladd': 4})
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "f "])
set ve=onemore
call setpos('.', [0, 2, 1, 2])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["cb\t", "dfdef"])
set ve=onemore
call winrestview({'lnum': 2, 'col': 0, 'coladd': 1})
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["fb", "abc"])
set ve=onemore
call winrestview({'lnum': 2, 'col': 3, 'coladd': 2})
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["bccbb", "a"])
set ve=all
call setpos('.', [0, 1, 6, 0])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["aa", "ba"])
set ve=all
call cursor([1, 2, 4])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["cc fec", " "])
set ve=all
call setpos('.', [0, 2, 2, 2])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "faa a"])
set ve=all
call setpos('.', [0, 1, 2, 4])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abc"])
set ve=onemore
call cursor([1, 3, 0])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["c e ", "def f"])
set ve=
call setpos('.', [0, 2, 1, 0])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["b\te", "ada\tb"])
set ve=onemore
call cursor([1, 1, 4])
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["b\tef a", "ece "])
set ve=all
call winrestview({'lnum': 1, 'col': 3, 'coladd': 0})
echo St()
normal! l
echo St()
normal! h
echo St()
normal! j
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("iX\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("iXY\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=insert
call cursor(1,1)
call feedkeys("i\<Right>\<Right>\<Right>\<Right>X\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=insert
call cursor(1,1)
call feedkeys("i\<Right>\<Right>\<Right>\<Right>\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("i\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("iX\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("aX\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("AX\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("IX\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys("iX\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys("aX\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys("AX\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys("RX\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys("gRX\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("RX\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("gRX\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("rX", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("3rX", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys("rX", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("i\<CR>X\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys("i\<CR>X\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call setreg('a', 'Z')
call feedkeys("ip\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call setreg('"', 'Z')
call feedkeys("p", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call setreg('"', 'Z')
call feedkeys("P", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 2l
call setreg('"', 'Z')
call feedkeys("p", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 2l
call setreg('"', 'Z')
call feedkeys("P", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call setreg('a', 'XY')
call feedkeys("i\<C-R>a\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("x", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("dl", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 3l
call feedkeys("x", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 1l
call feedkeys("x", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abcdef')
set ve=all
call winrestview({'lnum':1,'col':2,'coladd':1})
call feedkeys("x", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abcdef')
set ve=all
call winrestview({'lnum':1,'col':2,'coladd':1})
call feedkeys("d$", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc def')
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys("dw", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 3l
call feedkeys("dl", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, ['abcdef','xyz'])
set ve=all
call winrestview({'lnum':1,'col':2,'coladd':1})
call feedkeys("dd", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
call feedkeys("iX\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, ['abc','abcdef'])
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("i\<Down>X\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys("x", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=insert
call cursor(1,1)
call feedkeys("i\<Right>\<Right>\<Right>\<Right>\<Left>X\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("i\<Home>X\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, 'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("i\<End>X\<Esc>", "x")
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,['abc def','xyz'])
set ve=all
call cursor(1,1)
normal! 5l
normal! w
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,'abc def')
set ve=all
call cursor(1,1)
normal! 2l
normal! e
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,'abc def')
set ve=all
call cursor(1,7)
normal! 2h
normal! b
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,'abc def')
set ve=all
call cursor(1,1)
normal! 5l
normal! W
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,'abc def')
set ve=all
call cursor(1,1)
normal! 2l
normal! E
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,'abc def')
set ve=all
call cursor(1,7)
normal! 2h
normal! B
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb c")
set ve=all
call cursor(1,1)
normal! 2l
normal! w
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, '(abc) def')
set ve=all
call cursor(1,1)
normal! 5l
normal! %
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, '(abc)')
set ve=all
call cursor(1,1)
normal! 8l
normal! %
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\t(b)")
set ve=all
call cursor(1,1)
normal! 2l
normal! %
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,'abc def')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys('dw', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,'ABC DEF')
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys('guw', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,'a\tb c')
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys('cwX\<Esc>', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,'abc')
set ve=all
call cursor(1,1)
normal! 5l
normal! yl
echo string(getreg('"'))
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 2l
normal! yl
echo string(getreg('"'))
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 2l
normal! y$
echo string(getreg('"'))
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb c")
set ve=all
call cursor(1,1)
normal! 2l
normal! yw
echo string(getreg('"'))
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,['abc','def'])
set ve=all
call cursor(1,1)
normal! 2l
normal! yj
echo string(getreg('"'))
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,['abc','def'])
set ve=all
call cursor(1,1)
normal! 5l
normal! yj
echo string(getreg('"'))
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,['abc def','ghi'])
set ve=all
call cursor(1,1)
normal! 5l
normal! yw
echo string(getreg('"'))
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,'abc def')
set ve=all
call cursor(1,1)
normal! 2l
normal! yw
normal! $
call feedkeys('p', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys('~', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys('~', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys('g~l', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,'abc')
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys('gUl', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys('gUl', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,'a日b')
set ve=all
call cursor(1,1)
normal! 1l
call feedkeys('gUl', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,'ABC DEF')
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys('g~e', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,['abc','def'])
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys('J', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,['abc','def'])
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys('J', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys('gJ', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,'a日b')
set ve=all
call cursor(1,1)
normal! 1l
call feedkeys('gJ', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,['abc','def'])
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys('dj', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,['abc','def'])
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys('d}', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,['a\tb','cdef'])
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys('d}', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1, "a\tb")
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys('dj', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,['a\tb','cdef'])
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys('y}', 'x')
echo string(getreg('"'))
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,['abc','def'])
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys('y}', 'x')
echo string(getreg('"'))
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,'abc def')
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys('d}', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
echo getline(1,'$')
call setline(1,['abc def','xyz'])
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys('J', 'x')
echo getline(1,'$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def", ""])
set ve=all
call cursor(1, 1)
normal! 5l
let t = b:changedtick
call feedkeys("vjjd", 'x')
echo b:changedtick - t
echo getline(1, '$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def", "ghi"])
set ve=all
call cursor(1, 1)
normal! 5l
let t = b:changedtick
call feedkeys("vjjd", 'x')
echo b:changedtick - t
echo getline(1, '$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
normal! 5l
let t = b:changedtick
call feedkeys("vjd", 'x')
echo b:changedtick - t
echo getline(1, '$')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1, 1)
call feedkeys("vlll", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1, 1)
call feedkeys("vllll", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1, 1)
call feedkeys("vlllll", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1, 1)
normal! 5l
call feedkeys("vll", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
call cursor(1, 1)
call feedkeys("vlll", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
call cursor(1, 1)
call feedkeys("vllll", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=onemore
call cursor(1, 1)
call feedkeys("vllll", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1, 1)
call feedkeys("vllly", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1, 1)
call feedkeys("vlllld", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1, 1)
call feedkeys("vllllcX\<Esc>", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
call feedkeys("vlllly", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
call feedkeys("vllllld", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
call feedkeys("vllllcX\<Esc>", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
call feedkeys("vjd", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
call feedkeys("vjy", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
call feedkeys("vjcX\<Esc>", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
normal! 5l
call feedkeys("vjd", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
normal! 5l
call feedkeys("vjy", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
normal! 5l
call feedkeys("vjcX\<Esc>", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
call feedkeys("v$d", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
call feedkeys("v$y", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
call feedkeys("v$cX\<Esc>", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
call cursor(1, 1)
call feedkeys("v$d", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
normal! 5l
call feedkeys("v$d", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
normal! 5l
call feedkeys("v$y", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
normal! 5l
call feedkeys("v$cX\<Esc>", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set sel=exclusive
set ve=all
call cursor(1, 1)
call feedkeys("vllld", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set sel=exclusive
set ve=all
call cursor(1, 1)
call feedkeys("v$d", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1, 1)
call feedkeys("vllllo", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1, 1)
call feedkeys("vllllod", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
normal! 5l
call feedkeys("vjo", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
normal! 5l
call feedkeys("vjoy", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1, 1)
call feedkeys("vlll\<Esc>", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
normal! gv
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1, 1)
call feedkeys("vllll\<Esc>", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
normal! gv
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
call feedkeys("vlll\<Esc>", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
normal! gv
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
call feedkeys("vjd\<Esc>", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
normal! gv
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
call feedkeys("vllllo\<Esc>", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
normal! gv
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1, 1)
normal! 5l
call feedkeys("vjl\<Esc>", "x")
echo getpos('v') getpos('.') getpos("'<") getpos("'>") getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo St()
normal! gv
normal! gv
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abc', 'def'])
set ve=all
call setpos("'<", [0, 1, 4, 0])
echo getpos("'<")
call setpos("'<", [0, 1, 3, 2])
echo getpos("'<")
call setpos("'>", [0, 2, 4, 1])
echo getpos("'>")
normal! gv
echo getpos('v') getcurpos() mode()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>4ly", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>4lly", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>4ll$y", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>4l2j5ly", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>4l2j5ly", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5ly", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j$y", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j$y", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>4l2j$y", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>4l2j$y", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jy", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jy", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>j$y", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>j$y", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>j4ly", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5ly", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5ly", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5ly", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5ly", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "abcdef", ""])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5ly", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "abcdef", ""])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2lj$y", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
set sel=exclusive
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5ly", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5ld", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5ld", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>4l2j$d", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>4l2j$d", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j$d", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jd", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jd", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>j$d", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>j$d", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>j4ld", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>jD", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>jD", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5ld", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5ld", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "abcdef", ""])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5ld", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "abcdef", ""])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2lj$d", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
set sel=exclusive
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5ld", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5l~", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
echo getline(1, "$")
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lU", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lo", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lo", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lO", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lO", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5loO", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lOy", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lOd", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lOd", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jO", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jO", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jo", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jo", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
set sel=exclusive
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lO", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>4l2j2lIX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>4l2j$IX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jIX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lIXY\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lIX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lIX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "abcdef", ""])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lIX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>jIX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>4l2j2lAX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>4l2j$AX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jAX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lAXY\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lAX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lAX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "abcdef", ""])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lAX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>jAX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>4l2j2lcX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>4l2j$cX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jcX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lcXY\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lcX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lcX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "abcdef", ""])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lcX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>jcX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>4l2j2lcXY\<CR>Z\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>4l2j2lrX", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>4l2j$rX", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jrX", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lrX", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lrX", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lrX", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lr日", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "abcdef", ""])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lrX", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>jrX", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>4l2j2lIX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>4l2j$IX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jIX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lIXY\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lIX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lIX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "abcdef", ""])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lIX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>jIX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>4l2j2lAX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>4l2j$AX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jAX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lAXY\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lAX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lAX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "abcdef", ""])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lAX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>jAX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>4l2j2lcX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>4l2j$cX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jcX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lcXY\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lcX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lcX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "abcdef", ""])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lcX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>jcX\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>4l2j2lcXY\<CR>Z\<Esc>", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>4l2j2lrX", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>4l2j$rX", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jrX", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lrX", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lrX", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lrX", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lr日", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "abcdef", ""])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2j5lrX", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef", "ab"])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>jrX", "x")
echo getpos('v') getpos('.') getcurpos() mode()
echo getline(1, '$')
echo string(getreg('"')) getregtype('"')
echo getpos("'[") getpos("']")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abcdef', 'ghijkl'])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2ljy", "x")
echo getregtype("\"") getregwidth("\"")
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abcdef', 'ghijkl'])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2ljy", "x")
call setpos(".", [0, 1, 5, 3])
call feedkeys("p", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abcdef', 'ghijkl'])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2ljy", "x")
call setpos(".", [0, 1, 5, 3])
call feedkeys("P", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abcdef', 'ghijkl'])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2ljy", "x")
call setpos(".", [0, 1, 5, 3])
call feedkeys("2p", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abc', 'ghijkl', 'mn'])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2jy", "x")
call setpos(".", [0, 1, 4, 2])
call feedkeys("p", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abc', 'ghijkl', 'mn'])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2jy", "x")
call setpos(".", [0, 1, 4, 2])
call feedkeys("P", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['a	b', 'ghijkl'])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>ly", "x")
call setpos(".", [0, 1, 6, 2])
call feedkeys("p", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['a	b', 'ghijkl'])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>ly", "x")
call setpos(".", [0, 1, 3, 1])
call feedkeys("p", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['a日b', 'ghijkl'])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>ly", "x")
call setpos(".", [0, 1, 4, 1])
call feedkeys("p", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abcdef', 'ghijkl'])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2ljy", "x")
call cursor(1, 1)
call feedkeys("\<C-v>4l2j2lp", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abcdef', 'ghijkl'])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2ljy", "x")
call cursor(1, 1)
call feedkeys("\<C-v>4l2j2lP", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abc', 'ghijkl', 'mn'])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2jy", "x")
call setpos(".", [0, 1, 5, 2])
call feedkeys("\<C-v>jp", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abc', 'ghijkl', 'mn'])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>2l2jy", "x")
call setpos(".", [0, 1, 5, 2])
call feedkeys("\<C-v>jP", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['a	b', 'ghijkl'])
set ve=all
call cursor(1, 1)
call feedkeys("\<C-v>ly", "x")
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jp", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abcdef', 'ghijkl'])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2ljy", "x")
echo getregtype("\"") getregwidth("\"")
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abcdef', 'ghijkl'])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2ljy", "x")
call setpos(".", [0, 1, 5, 3])
call feedkeys("p", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abcdef', 'ghijkl'])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2ljy", "x")
call setpos(".", [0, 1, 5, 3])
call feedkeys("P", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abcdef', 'ghijkl'])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2ljy", "x")
call setpos(".", [0, 1, 5, 3])
call feedkeys("2p", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abc', 'ghijkl', 'mn'])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2jy", "x")
call setpos(".", [0, 1, 4, 2])
call feedkeys("p", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abc', 'ghijkl', 'mn'])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2jy", "x")
call setpos(".", [0, 1, 4, 2])
call feedkeys("P", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['a	b', 'ghijkl'])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>ly", "x")
call setpos(".", [0, 1, 6, 2])
call feedkeys("p", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['a	b', 'ghijkl'])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>ly", "x")
call setpos(".", [0, 1, 3, 1])
call feedkeys("p", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['a日b', 'ghijkl'])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>ly", "x")
call setpos(".", [0, 1, 4, 1])
call feedkeys("p", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abcdef', 'ghijkl'])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2ljy", "x")
call cursor(1, 1)
call feedkeys("\<C-v>4l2j2lp", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abcdef', 'ghijkl'])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2ljy", "x")
call cursor(1, 1)
call feedkeys("\<C-v>4l2j2lP", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abc', 'ghijkl', 'mn'])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2jy", "x")
call setpos(".", [0, 1, 5, 2])
call feedkeys("\<C-v>jp", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['abc', 'ghijkl', 'mn'])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>2l2jy", "x")
call setpos(".", [0, 1, 5, 2])
call feedkeys("\<C-v>jP", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ['a	b', 'ghijkl'])
set ve=block
call cursor(1, 1)
call feedkeys("\<C-v>ly", "x")
call setpos(".", [0, 1, 4, 2])
call feedkeys("\<C-v>jp", "x")
echo getline(1, "$")
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc", "abc"])
set ve=all
call cursor(1,1)
normal! 8l
call feedkeys("fb", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc"])
set ve=all
call cursor(1,1)
normal! 8l
call feedkeys("Fa", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc"])
set ve=all
call cursor(1,1)
normal! 8l
call feedkeys("ta", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc"])
set ve=all
call cursor(1,1)
normal! 8l
call feedkeys("Ta", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc"])
set ve=all
call cursor(1,1)
normal! 8l
call feedkeys("fb;", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc"])
set ve=all
call cursor(1,1)
normal! 8l
call feedkeys("Fa;", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc"])
set ve=all
call cursor(1,1)
normal! 1l
call feedkeys("fb,", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc"])
set ve=all
call cursor(1,1)
normal! 1l
call feedkeys("Fa,", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=all
call cursor(1,1)
call feedkeys("f\<Tab>", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=all
call cursor(1,1)
call feedkeys("t\<Tab>", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=all
call cursor(1,1)
call feedkeys("2f\<Tab>", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=all
call cursor(1,1)
call feedkeys("f\<Tab>df", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=all
call cursor(1,1)
call feedkeys("f\<Tab>dt", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb"])
set ve=all
call cursor(1,1)
call feedkeys("dtb", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb"])
set ve=all
call cursor(1,1)
call feedkeys("dt\<Tab>", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc def"])
set ve=all
call cursor(1,1)
call setpos('.', [0, 1, 8, 2])
call feedkeys("Fb", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a. b. c"])
set ve=all
call cursor(1,1)
call setpos('.', [0, 1, 7, 2])
call feedkeys(")", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a. b. c"])
set ve=all
call cursor(1,1)
call setpos('.', [0, 1, 7, 2])
call feedkeys("(", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["{ a }", "b"])
set ve=all
call cursor(1,1)
call setpos('.', [0, 1, 6, 2])
call feedkeys("}", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["{ a }", "b"])
set ve=all
call cursor(1,1)
call setpos('.', [0, 1, 6, 2])
call feedkeys("{", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["((a))", "x"])
set ve=all
call cursor(1,1)
call setpos('.', [0, 1, 6, 2])
call feedkeys("[(", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a", "{", "}"])
set ve=all
call cursor(1,1)
call setpos('.', [0, 1, 2, 1])
call feedkeys("]]", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a", "{", "}"])
set ve=all
call cursor(3,1)
call feedkeys("[[", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc", "abc"])
set ve=all
call cursor(1,1)
call setpos('.', [0, 1, 8, 2])
let @/ = 'bc'
call feedkeys("n", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc", "abc"])
set ve=all
call cursor(1,1)
call setpos('.', [0, 1, 8, 2])
let @/ = 'bc'
call feedkeys("N", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc", "abc"])
set ve=all
call cursor(1,1)
call setpos('.', [0, 1, 8, 2])
call feedkeys("*", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc", "abc"])
set ve=all
call cursor(1,1)
call setpos('.', [0, 1, 8, 2])
call feedkeys("#", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc", "abc"])
set ve=all
call cursor(1,1)
call setpos('.', [0, 1, 8, 2])
call feedkeys('/abc\<CR>', 'x')
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc", "abc"])
set ve=all
call cursor(1,1)
call setpos('.', [0, 1, 8, 2])
call feedkeys('?bc\<CR>', 'x')
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef"])
set ve=all
call cursor(1,1)
call setpos('.', [0, 1, 4, 3])
call feedkeys("ma", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call setpos('.', [0, 2, 1, 0])
normal! `a
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef"])
set ve=all
call cursor(1,1)
call setpos('.', [0, 1, 4, 3])
call feedkeys("ma", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call setpos('.', [0, 2, 1, 0])
normal! 'a
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef"])
set ve=all
call cursor(1,1)
call setpos('.', [0, 1, 4, 3])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call setpos('.', [0, 2, 1, 0])
normal! G
normal! ``
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef"])
set ve=all
call setpos('.', [0, 1, 4, 3])
call feedkeys("iX\<Esc>", "x")
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call setpos('.', [0, 2, 1, 0])
normal! gi
call feedkeys("Y\<Esc>", "x")
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abcdef"])
set ve=all
call setpos('.', [0, 1, 4, 2])
call feedkeys("iX\<Esc>", "x")
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call setpos('.', [0, 1, 1, 0])
normal! gi
call feedkeys("Y\<Esc>", "x")
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc 5"])
set ve=all
call setpos('.', [0, 1, 6, 2])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('\<C-A>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc 5"])
set ve=all
call setpos('.', [0, 1, 6, 2])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('\<C-X>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc 5"])
set ve=all
call setpos('.', [0, 1, 5, 0])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('\<C-A>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc 5"])
set ve=all
call setpos('.', [0, 1, 2, 1])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('\<C-A>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call setpos('.', [0, 1, 4, 2])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('\<C-A>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call setpos('.', [0, 1, 4, 2])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('RX\<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call setpos('.', [0, 1, 4, 2])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('gRX\<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('grX', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb"])
set ve=all
call cursor(1,1)
normal! 2l
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('RX\<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc", "abc"])
set ve=onemore
call cursor(1,1)
normal! 8l
call feedkeys("fb", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc"])
set ve=onemore
call cursor(1,1)
normal! 8l
call feedkeys("Fa", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc"])
set ve=onemore
call cursor(1,1)
normal! 8l
call feedkeys("ta", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc"])
set ve=onemore
call cursor(1,1)
normal! 8l
call feedkeys("Ta", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc"])
set ve=onemore
call cursor(1,1)
normal! 8l
call feedkeys("fb;", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc"])
set ve=onemore
call cursor(1,1)
normal! 8l
call feedkeys("Fa;", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc"])
set ve=onemore
call cursor(1,1)
normal! 1l
call feedkeys("fb,", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc"])
set ve=onemore
call cursor(1,1)
normal! 1l
call feedkeys("Fa,", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=onemore
call cursor(1,1)
call feedkeys("f\<Tab>", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=onemore
call cursor(1,1)
call feedkeys("t\<Tab>", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=onemore
call cursor(1,1)
call feedkeys("2f\<Tab>", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=onemore
call cursor(1,1)
call feedkeys("f\<Tab>df", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=onemore
call cursor(1,1)
call feedkeys("f\<Tab>dt", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb"])
set ve=onemore
call cursor(1,1)
call feedkeys("dtb", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb"])
set ve=onemore
call cursor(1,1)
call feedkeys("dt\<Tab>", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc def"])
set ve=onemore
call cursor(1,1)
call setpos('.', [0, 1, 8, 2])
call feedkeys("Fb", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a. b. c"])
set ve=onemore
call cursor(1,1)
call setpos('.', [0, 1, 7, 2])
call feedkeys(")", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a. b. c"])
set ve=onemore
call cursor(1,1)
call setpos('.', [0, 1, 7, 2])
call feedkeys("(", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["{ a }", "b"])
set ve=onemore
call cursor(1,1)
call setpos('.', [0, 1, 6, 2])
call feedkeys("}", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["{ a }", "b"])
set ve=onemore
call cursor(1,1)
call setpos('.', [0, 1, 6, 2])
call feedkeys("{", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["((a))", "x"])
set ve=onemore
call cursor(1,1)
call setpos('.', [0, 1, 6, 2])
call feedkeys("[(", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a", "{", "}"])
set ve=onemore
call cursor(1,1)
call setpos('.', [0, 1, 2, 1])
call feedkeys("]]", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a", "{", "}"])
set ve=onemore
call cursor(3,1)
call feedkeys("[[", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc", "abc"])
set ve=onemore
call cursor(1,1)
call setpos('.', [0, 1, 8, 2])
let @/ = 'bc'
call feedkeys("n", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc", "abc"])
set ve=onemore
call cursor(1,1)
call setpos('.', [0, 1, 8, 2])
let @/ = 'bc'
call feedkeys("N", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc", "abc"])
set ve=onemore
call cursor(1,1)
call setpos('.', [0, 1, 8, 2])
call feedkeys("*", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc", "abc"])
set ve=onemore
call cursor(1,1)
call setpos('.', [0, 1, 8, 2])
call feedkeys("#", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc", "abc"])
set ve=onemore
call cursor(1,1)
call setpos('.', [0, 1, 8, 2])
call feedkeys('/abc\<CR>', 'x')
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc abc", "abc"])
set ve=onemore
call cursor(1,1)
call setpos('.', [0, 1, 8, 2])
call feedkeys('?bc\<CR>', 'x')
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef"])
set ve=onemore
call cursor(1,1)
call setpos('.', [0, 1, 4, 3])
call feedkeys("ma", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call setpos('.', [0, 2, 1, 0])
normal! `a
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef"])
set ve=onemore
call cursor(1,1)
call setpos('.', [0, 1, 4, 3])
call feedkeys("ma", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call setpos('.', [0, 2, 1, 0])
normal! 'a
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef"])
set ve=onemore
call cursor(1,1)
call setpos('.', [0, 1, 4, 3])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call setpos('.', [0, 2, 1, 0])
normal! G
normal! ``
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef"])
set ve=onemore
call setpos('.', [0, 1, 4, 3])
call feedkeys("iX\<Esc>", "x")
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call setpos('.', [0, 2, 1, 0])
normal! gi
call feedkeys("Y\<Esc>", "x")
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abcdef"])
set ve=all
call setpos('.', [0, 1, 4, 2])
call feedkeys("iX\<Esc>", "x")
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call setpos('.', [0, 1, 1, 0])
normal! gi
call feedkeys("Y\<Esc>", "x")
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc 5"])
set ve=onemore
call setpos('.', [0, 1, 6, 2])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('\<C-A>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc 5"])
set ve=onemore
call setpos('.', [0, 1, 6, 2])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('\<C-X>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc 5"])
set ve=onemore
call setpos('.', [0, 1, 5, 0])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('\<C-A>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc 5"])
set ve=onemore
call setpos('.', [0, 1, 2, 1])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('\<C-A>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=onemore
call setpos('.', [0, 1, 4, 2])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('\<C-A>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=onemore
call setpos('.', [0, 1, 4, 2])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('RX\<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=onemore
call setpos('.', [0, 1, 4, 2])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('gRX\<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=onemore
call cursor(1,1)
normal! 5l
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('grX', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\tb"])
set ve=onemore
call cursor(1,1)
normal! 2l
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('RX\<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('i\<BS>\<BS>X\<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('i\<BS>\<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc def"])
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys('iX\<Esc>', 'x')
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call setpos('.', [0, 1, 9, 2])
call feedkeys('i\<C-W>Y\<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc def"])
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys('iX\<Esc>', 'x')
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call setpos('.', [0, 1, 9, 2])
call feedkeys('i\<C-U>Y\<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('i\<Home>X\<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('i\<BS>\<CR>X\<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('i\<C-O>lX\<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call cursor(1,1)
normal! 5l
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('i\<C-O>l\<CR>X\<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "abcdef"])
set ve=all
set wrap
call cursor(1,1)
call setpos('.', [0, 1, 4, 3])
call feedkeys("gj", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abcdef", "abc"])
set ve=all
set wrap
call cursor(1,1)
normal! $
call feedkeys("gj", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=all
call cursor(1,1)
call feedkeys("f\<Tab>d,", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=all
call cursor(1,1)
call feedkeys("f\<Tab>d;", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=all
call cursor(1,1)
call feedkeys("f\<Tab>y,", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=all
call cursor(1,1)
call feedkeys("f\<Tab>c,X\<Esc>", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1,1)
call setreg('"', 'ZZ\n', 'V')
call setpos('.', [0, 1, 4, 2])
call feedkeys("p", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1,1)
call setreg('"', 'ZZ\n', 'V')
call setpos('.', [0, 1, 4, 2])
call feedkeys("P", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1,1)
call setreg('"', 'ZZ\n', 'V')
call setpos('.', [0, 1, 4, 2])
call feedkeys("gp", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call cursor(1,1)
call setreg('"', 'ZZ\n', 'V')
call setpos('.', [0, 1, 4, 2])
call feedkeys("gP", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call setpos('.', [0, 1, 4, 2])
call feedkeys("~", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call setpos('.', [0, 1, 4, 2])
call feedkeys("3~", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call setpos('.', [0, 1, 4, 2])
call feedkeys("g~l", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=all
call setpos('.', [0, 1, 4, 2])
call feedkeys("gUl", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=all
call setpos('.', [0, 1, 4, 2])
call feedkeys("~~", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "abc"])
set ve=all
call setpos('.', [0, 1, 1, 0])
call feedkeys("~", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b"])
set ve=all
call setpos('.', [0, 1, 2, 1])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b"])
set ve=all
call setpos('.', [0, 1, 2, 1])
call feedkeys("l", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b"])
set ve=all
call setpos('.', [0, 1, 2, 1])
call feedkeys("h", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b"])
set ve=all
call setpos('.', [0, 1, 2, 1])
call feedkeys("x", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b"])
set ve=all
call setpos('.', [0, 1, 2, 1])
call feedkeys("ma", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call setpos('.', [0, 1, 1, 0])
echo getpos("'a")
normal! `a
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b"])
set ve=all
call setpos('.', [0, 1, 2, 1])
call feedkeys("ma", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call setpos('.', [0, 1, 1, 0])
normal! 'a
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b"])
set ve=all
call setpos('.', [0, 1, 3, 1])
call feedkeys("vll", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abcdef"])
set ve=all
set tw=4 fo=a
call setpos('.', [0, 1, 5, 2])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('i \<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abcdef"])
set ve=all
set tw=4 fo=a
call setpos('.', [0, 1, 5, 2])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('i x\<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc def"])
set ve=all
set tw=6 fo=a
call setpos('.', [0, 1, 5, 2])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('i \<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=onemore
call cursor(1,1)
call feedkeys("f\<Tab>d,", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=onemore
call cursor(1,1)
call feedkeys("f\<Tab>d;", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=onemore
call cursor(1,1)
call feedkeys("f\<Tab>y,", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["\tabc\tdef"])
set ve=onemore
call cursor(1,1)
call feedkeys("f\<Tab>c,X\<Esc>", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=onemore
call cursor(1,1)
call setreg('"', 'ZZ\n', 'V')
call setpos('.', [0, 1, 4, 2])
call feedkeys("p", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=onemore
call cursor(1,1)
call setreg('"', 'ZZ\n', 'V')
call setpos('.', [0, 1, 4, 2])
call feedkeys("P", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=onemore
call cursor(1,1)
call setreg('"', 'ZZ\n', 'V')
call setpos('.', [0, 1, 4, 2])
call feedkeys("gp", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=onemore
call cursor(1,1)
call setreg('"', 'ZZ\n', 'V')
call setpos('.', [0, 1, 4, 2])
call feedkeys("gP", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=onemore
call setpos('.', [0, 1, 4, 2])
call feedkeys("~", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=onemore
call setpos('.', [0, 1, 4, 2])
call feedkeys("3~", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=onemore
call setpos('.', [0, 1, 4, 2])
call feedkeys("g~l", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=onemore
call setpos('.', [0, 1, 4, 2])
call feedkeys("gUl", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc", "def"])
set ve=onemore
call setpos('.', [0, 1, 4, 2])
call feedkeys("~~", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["", "abc"])
set ve=onemore
call setpos('.', [0, 1, 1, 0])
call feedkeys("~", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b"])
set ve=onemore
call setpos('.', [0, 1, 2, 1])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b"])
set ve=onemore
call setpos('.', [0, 1, 2, 1])
call feedkeys("l", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b"])
set ve=onemore
call setpos('.', [0, 1, 2, 1])
call feedkeys("h", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b"])
set ve=onemore
call setpos('.', [0, 1, 2, 1])
call feedkeys("x", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b"])
set ve=onemore
call setpos('.', [0, 1, 2, 1])
call feedkeys("ma", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call setpos('.', [0, 1, 1, 0])
echo getpos("'a")
normal! `a
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b"])
set ve=onemore
call setpos('.', [0, 1, 2, 1])
call feedkeys("ma", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call setpos('.', [0, 1, 1, 0])
normal! 'a
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["a\u65e5b"])
set ve=onemore
call setpos('.', [0, 1, 3, 1])
call feedkeys("vll", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abcdef"])
set ve=onemore
set tw=4 fo=a
call setpos('.', [0, 1, 5, 2])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('i \<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abcdef"])
set ve=onemore
set tw=4 fo=a
call setpos('.', [0, 1, 5, 2])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('i x\<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc def"])
set ve=onemore
set tw=6 fo=a
call setpos('.', [0, 1, 5, 2])
call feedkeys("", "x")
echo getline(1, '$')
echo string(getreg('"'))
echo St()
call feedkeys('i \<Esc>', 'x')
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
set ve=all
call setline(1, ["a	b", "a日b", "abc", ""])
echo string(getregion([0,1,1,0],[0,1,3,2]))
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
set ve=all
call setline(1, ["a	b", "a日b", "abc", ""])
echo string(getregionpos([0,1,1,0],[0,1,3,2]))
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
set ve=all
call setline(1, ["a	b", "a日b", "abc", ""])
echo string(getregionpos([0,1,1,0],[0,1,3,2], {'eol': 1}))
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
set ve=all
call setline(1, ["a	b", "a日b", "abc", ""])
echo string(getregionpos([0,1,2,3],[0,2,4,1]))
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
set ve=all
call setline(1, ["a	b", "a日b", "abc", ""])
echo string(getregion([0,1,2,3],[0,2,4,1]))
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
set ve=all
call setline(1, ["a	b", "a日b", "abc", ""])
echo string(getregion([0,1,2,3],[0,2,4,1], {'type': 'v', 'exclusive': 1}))
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
set ve=all
call setline(1, ["a	b", "a日b", "abc", ""])
echo string(getregionpos([0,2,1,0],[0,2,5,2]))
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
set ve=all
call setline(1, ["a	b", "a日b", "abc", ""])
echo string(getregion([0,2,1,0],[0,2,5,2]))
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
set ve=all
call setline(1, ["a	b", "a日b", "abc", ""])
echo string(getregion([0,3,1,0],[0,4,1,3]))
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
set ve=all
call setline(1, ["a	b", "a日b", "abc", ""])
echo string(getregionpos([0,3,1,0],[0,4,1,3]))
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
set ve=all
call setline(1, ["a	b", "a日b", "abc", ""])
echo string(getregionpos([0,1,1,0],[0,2,3,2], {'type': "\x161"}))
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
set ve=all
call setline(1, ["a	b", "a日b", "abc", ""])
echo string(getregion([0,1,1,0],[0,2,3,2], {'type': "\x161"}))
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
set ve=block
call setline(1, ["abc", "def"])
echo string(getregionpos([0,1,1,0],[0,1,4,2]))
"---
function! St()
  let p = getcurpos()
  let v = winsaveview()
  return [line('.'), col('.'), p[2], p[3], p[4], virtcol('.'), v.col, v.coladd, v.curswant, &ve, &l:ve]
endfunction
call setline(1, ["abc"])
set ve=onemore
echo string(getregion([0,1,1,0],[0,1,4,0]))
