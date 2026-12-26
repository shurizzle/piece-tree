mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | execute "normal! x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | call feedkeys("x", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | call feedkeys("x", "xn") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | execute "normal xx" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | execute "normal! xx" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | call feedkeys("xx", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | call feedkeys("xx", "xn") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | execute "normal 3x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | execute "normal! 3x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | call feedkeys("3x", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | call feedkeys("3x", "xn") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x 3x| catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x 3x| catch | echo v:exception | endtry
try | execute "normal! x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x 3x| catch | echo v:exception | endtry
try | call feedkeys("x", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x 3x| catch | echo v:exception | endtry
try | call feedkeys("x", "xn") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nmap x dd| catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nmap x dd| catch | echo v:exception | endtry
try | execute "normal! x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nmap x dd| catch | echo v:exception | endtry
try | call feedkeys("x", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nmap x dd| catch | echo v:exception | endtry
try | call feedkeys("x", "xn") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap w b| catch | echo v:exception | endtry
try | execute "normal $w" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap w b| catch | echo v:exception | endtry
try | execute "normal! $w" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap w b| catch | echo v:exception | endtry
try | call feedkeys("$w", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap w b| catch | echo v:exception | endtry
try | call feedkeys("$w", "xn") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X x| catch | echo v:exception | endtry
try | execute "normal X." | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X x| catch | echo v:exception | endtry
try | execute "normal! X." | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X x| catch | echo v:exception | endtry
try | call feedkeys("X.", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X x| catch | echo v:exception | endtry
try | call feedkeys("X.", "xn") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X x| catch | echo v:exception | endtry
try | execute "normal XX.." | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X x| catch | echo v:exception | endtry
try | execute "normal! XX.." | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X x| catch | echo v:exception | endtry
try | call feedkeys("XX..", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X x| catch | echo v:exception | endtry
try | call feedkeys("XX..", "xn") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x <Nop>| catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x <Nop>| catch | echo v:exception | endtry
try | execute "normal! x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x <Nop>| catch | echo v:exception | endtry
try | call feedkeys("x", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x <Nop>| catch | echo v:exception | endtry
try | call feedkeys("x", "xn") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x <Nop>| catch | echo v:exception | endtry
try | execute "normal xx" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x <Nop>| catch | echo v:exception | endtry
try | execute "normal! xx" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x <Nop>| catch | echo v:exception | endtry
try | call feedkeys("xx", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x <Nop>| catch | echo v:exception | endtry
try | call feedkeys("xx", "xn") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x ""| catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x ""| catch | echo v:exception | endtry
try | execute "normal! x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x ""| catch | echo v:exception | endtry
try | call feedkeys("x", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x ""| catch | echo v:exception | endtry
try | call feedkeys("x", "xn") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nmap a b| catch | echo v:exception | endtry
try | nmap b c| catch | echo v:exception | endtry
try | nmap c x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nmap a b| catch | echo v:exception | endtry
try | nmap b c| catch | echo v:exception | endtry
try | nmap c x| catch | echo v:exception | endtry
try | execute "normal! a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nmap a b| catch | echo v:exception | endtry
try | nnoremap b c| catch | echo v:exception | endtry
try | nmap c x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a b| catch | echo v:exception | endtry
try | nmap b x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nmap a b| catch | echo v:exception | endtry
try | nnoremap b x| catch | echo v:exception | endtry
try | nmap x dd| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nmap a a| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nmap a b| catch | echo v:exception | endtry
try | nmap b a| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nmap a ax| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a ax| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | set mmd=5| catch | echo v:exception | endtry
try | nmap a ax| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | set mmd=5| catch | echo v:exception | endtry
try | nmap a aaaax| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | set mmd=5| catch | echo v:exception | endtry
try | nmap a aaaa| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | set mmd=1| catch | echo v:exception | endtry
try | nmap a x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | set mmd=2| catch | echo v:exception | endtry
try | nmap a b| catch | echo v:exception | endtry
try | nmap b x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | set mmd=3| catch | echo v:exception | endtry
try | nmap a b| catch | echo v:exception | endtry
try | nmap b x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("a", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("a", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("a", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("a", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | call feedkeys("a", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> ab x| catch | echo v:exception | endtry
try | nnoremap abc dd| catch | echo v:exception | endtry
try | call feedkeys("a", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap <buffer> ab dd| catch | echo v:exception | endtry
try | call feedkeys("a", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("a", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | call feedkeys("a", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | set notimeout| catch | echo v:exception | endtry
try | call feedkeys("a", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("ab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | execute "normal ab" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("ab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("ab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("ab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | call feedkeys("ab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> ab x| catch | echo v:exception | endtry
try | nnoremap abc dd| catch | echo v:exception | endtry
try | call feedkeys("ab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap <buffer> ab dd| catch | echo v:exception | endtry
try | call feedkeys("ab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("ab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | call feedkeys("ab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | set notimeout| catch | echo v:exception | endtry
try | call feedkeys("ab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("abc", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | execute "normal abc" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("abc", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("abc", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("abc", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | call feedkeys("abc", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> ab x| catch | echo v:exception | endtry
try | nnoremap abc dd| catch | echo v:exception | endtry
try | call feedkeys("abc", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap <buffer> ab dd| catch | echo v:exception | endtry
try | call feedkeys("abc", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("abc", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | call feedkeys("abc", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | set notimeout| catch | echo v:exception | endtry
try | call feedkeys("abc", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("abd", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | execute "normal abd" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("abd", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("abd", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("abd", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | call feedkeys("abd", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> ab x| catch | echo v:exception | endtry
try | nnoremap abc dd| catch | echo v:exception | endtry
try | call feedkeys("abd", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap <buffer> ab dd| catch | echo v:exception | endtry
try | call feedkeys("abd", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("abd", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | call feedkeys("abd", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | set notimeout| catch | echo v:exception | endtry
try | call feedkeys("abd", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("ax", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | execute "normal ax" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("ax", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("ax", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("ax", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | call feedkeys("ax", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> ab x| catch | echo v:exception | endtry
try | nnoremap abc dd| catch | echo v:exception | endtry
try | call feedkeys("ax", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap <buffer> ab dd| catch | echo v:exception | endtry
try | call feedkeys("ax", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("ax", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | call feedkeys("ax", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | set notimeout| catch | echo v:exception | endtry
try | call feedkeys("ax", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("x", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("x", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("x", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("x", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | call feedkeys("x", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> ab x| catch | echo v:exception | endtry
try | nnoremap abc dd| catch | echo v:exception | endtry
try | call feedkeys("x", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap <buffer> ab dd| catch | echo v:exception | endtry
try | call feedkeys("x", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("x", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | call feedkeys("x", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | set notimeout| catch | echo v:exception | endtry
try | call feedkeys("x", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("abx", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | execute "normal abx" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("abx", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("abx", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("abx", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | call feedkeys("abx", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> ab x| catch | echo v:exception | endtry
try | nnoremap abc dd| catch | echo v:exception | endtry
try | call feedkeys("abx", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap <buffer> ab dd| catch | echo v:exception | endtry
try | call feedkeys("abx", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("abx", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | call feedkeys("abx", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | set notimeout| catch | echo v:exception | endtry
try | call feedkeys("abx", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("aa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | execute "normal aa" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("aa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("aa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("aa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | call feedkeys("aa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> ab x| catch | echo v:exception | endtry
try | nnoremap abc dd| catch | echo v:exception | endtry
try | call feedkeys("aa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap <buffer> ab dd| catch | echo v:exception | endtry
try | call feedkeys("aa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("aa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | call feedkeys("aa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | set notimeout| catch | echo v:exception | endtry
try | call feedkeys("aa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("aab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | execute "normal aab" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("aab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap abc D| catch | echo v:exception | endtry
try | call feedkeys("aab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("aab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab dd| catch | echo v:exception | endtry
try | nnoremap <nowait> a x| catch | echo v:exception | endtry
try | call feedkeys("aab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <nowait> ab x| catch | echo v:exception | endtry
try | nnoremap abc dd| catch | echo v:exception | endtry
try | call feedkeys("aab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | nnoremap <buffer> ab dd| catch | echo v:exception | endtry
try | call feedkeys("aab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap ab dd| catch | echo v:exception | endtry
try | call feedkeys("aab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | call feedkeys("aab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <buffer> a x| catch | echo v:exception | endtry
try | nnoremap a dd| catch | echo v:exception | endtry
try | set notimeout| catch | echo v:exception | endtry
try | call feedkeys("aab", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap jk <Esc>| catch | echo v:exception | endtry
try | call feedkeys("ijkxx", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap jk <Esc>| catch | echo v:exception | endtry
try | call feedkeys("ijxx", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap jk <Esc>| catch | echo v:exception | endtry
try | execute "normal ijkxx" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap jk <Esc>| catch | echo v:exception | endtry
try | execute "normal ijxx" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap jk <Esc>| catch | echo v:exception | endtry
try | execute "normal ijk" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap <C-L> foo| catch | echo v:exception | endtry
try | call feedkeys("i\<C-L>x", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap a b| catch | echo v:exception | endtry
try | call feedkeys("iaaa", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap a b| catch | echo v:exception | endtry
try | execute "normal iaaa" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap a b| catch | echo v:exception | endtry
try | inoremap b a| catch | echo v:exception | endtry
try | execute "normal iab" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | imap a b| catch | echo v:exception | endtry
try | imap b c| catch | echo v:exception | endtry
try | execute "normal ia" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | imap a <C-V>b| catch | echo v:exception | endtry
try | execute "normal ia" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap a <Esc>ix| catch | echo v:exception | endtry
try | execute "normal ia" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap <expr> a "xy"| catch | echo v:exception | endtry
try | execute "normal ia" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap <expr> a getline(".")| catch | echo v:exception | endtry
try | execute "normal ia" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap <expr> a repeat("z", 3)| catch | echo v:exception | endtry
try | execute "normal iaa" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap a <C-O>x| catch | echo v:exception | endtry
try | execute "normal ia" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap a <Cmd>let g:x = 1<CR>| catch | echo v:exception | endtry
try | execute "normal ia" | catch | echo v:exception | endtry
echo g:x

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap a <Cmd>let g:x = 1<CR>z| catch | echo v:exception | endtry
try | execute "normal ia" | catch | echo v:exception | endtry
echo g:x

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a <Cmd>let g:x = 1<CR>| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo g:x

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a <Cmd>let g:x = 1<CR>x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo g:x

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a <Cmd>normal! dd<CR>| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a <Cmd>let g:m = mode()<CR>| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo g:m

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | vnoremap a <Cmd>let g:m = mode()<CR>| catch | echo v:exception | endtry
try | execute "normal va" | catch | echo v:exception | endtry
echo g:m

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | xnoremap a d| catch | echo v:exception | endtry
try | execute "normal vea" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | vnoremap a d| catch | echo v:exception | endtry
try | execute "normal vea" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | vnoremap a d| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a d| catch | echo v:exception | endtry
try | execute "normal vea" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | xnoremap a d| catch | echo v:exception | endtry
try | nnoremap a x| catch | echo v:exception | endtry
try | execute "normal vea" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | xnoremap ie e| catch | echo v:exception | endtry
try | execute "normal vie" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | onoremap w e| catch | echo v:exception | endtry
try | execute "normal dw" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | onoremap w e| catch | echo v:exception | endtry
try | execute "normal w" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | onoremap w e| catch | echo v:exception | endtry
try | execute "normal cwX" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | onoremap w e| catch | echo v:exception | endtry
try | nnoremap w b| catch | echo v:exception | endtry
try | execute "normal $dw" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap d x| catch | echo v:exception | endtry
try | execute "normal dw" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap w b| catch | echo v:exception | endtry
try | execute "normal dw" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | onoremap w <Esc>| catch | echo v:exception | endtry
try | execute "normal dw" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | onoremap a <Esc>| catch | echo v:exception | endtry
try | execute "normal dap" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | onoremap i <Esc>| catch | echo v:exception | endtry
try | execute "normal diw" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | xnoremap i <Esc>| catch | echo v:exception | endtry
try | execute "normal viw" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | xnoremap a <Esc>| catch | echo v:exception | endtry
try | execute "normal vap" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | cnoremap a b| catch | echo v:exception | endtry
try | execute "normal :s/a/a\<CR>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | cnoremap x y| catch | echo v:exception | endtry
try | execute "normal :s/e/x/\<CR>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | cnoremap <C-A> foo| catch | echo v:exception | endtry
try | execute "normal :let g:x = "\<C-A>"\<CR>" | catch | echo v:exception | endtry
echo g:x

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | cnoremap x y| catch | echo v:exception | endtry
try | execute "normal :let g:x = 'x'\<CR>" | catch | echo v:exception | endtry
echo g:x

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | cnoremap x y| catch | echo v:exception | endtry
try | call feedkeys(":let g:x = 'x'\<CR>", "xt") | catch | echo v:exception | endtry
echo g:x

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | lnoremap a b| catch | echo v:exception | endtry
try | call feedkeys("ia", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a b| catch | echo v:exception | endtry
try | inoremap a c| catch | echo v:exception | endtry
try | call feedkeys("iaa\<Esc>a", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | map a x| catch | echo v:exception | endtry
try | map! a y| catch | echo v:exception | endtry
try | call feedkeys("ia\<Esc>a", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | map a x| catch | echo v:exception | endtry
try | call feedkeys("a", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | map a x| catch | echo v:exception | endtry
try | call feedkeys("va", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | map a x| catch | echo v:exception | endtry
try | call feedkeys("da", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | map a x| catch | echo v:exception | endtry
try | nunmap a| catch | echo v:exception | endtry
try | call feedkeys("a", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | map a x| catch | echo v:exception | endtry
try | sunmap a| catch | echo v:exception | endtry
try | call feedkeys("va", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | execute "normal fxx" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | execute "normal dfxx" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap e x| catch | echo v:exception | endtry
try | execute "normal re" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap e x| catch | echo v:exception | endtry
try | execute "normal fe" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap e x| catch | echo v:exception | endtry
try | execute "normal te" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap e x| catch | echo v:exception | endtry
try | execute "normal mee" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap e x| catch | echo v:exception | endtry
try | execute "normal \"ey" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | execute "normal \"ayy" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | execute "normal \"ayyw\"ap" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap y x| catch | echo v:exception | endtry
try | execute "normal \"ayy" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap y x| catch | echo v:exception | endtry
try | execute "normal yy" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap g x| catch | echo v:exception | endtry
try | execute "normal gg" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap g x| catch | echo v:exception | endtry
try | execute "normal g" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap g x| catch | echo v:exception | endtry
try | execute "normal gug" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap u x| catch | echo v:exception | endtry
try | execute "normal gUU" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap u x| catch | echo v:exception | endtry
try | execute "normal guu" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap u x| catch | echo v:exception | endtry
try | execute "normal gu" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap gg x| catch | echo v:exception | endtry
try | execute "normal G" | catch | echo v:exception | endtry
try | execute "normal gg" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap gx dd| catch | echo v:exception | endtry
try | execute "normal gx" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap gx dd| catch | echo v:exception | endtry
try | nnoremap g x| catch | echo v:exception | endtry
try | execute "normal gx" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap z x| catch | echo v:exception | endtry
try | execute "normal zz" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap zz x| catch | echo v:exception | endtry
try | execute "normal zz" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap zf x| catch | echo v:exception | endtry
try | execute "normal zfj" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap q x| catch | echo v:exception | endtry
try | execute "normal qaq" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap q x| catch | echo v:exception | endtry
try | execute "normal q" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap @ x| catch | echo v:exception | endtry
try | execute "normal @q" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <C-W> x| catch | echo v:exception | endtry
try | execute "normal \<C-W>w" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <C-W>x dd| catch | echo v:exception | endtry
try | execute "normal \<C-W>x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap 0 x| catch | echo v:exception | endtry
try | execute "normal 0" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap 0 x| catch | echo v:exception | endtry
try | execute "normal 10l" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap 0 x| catch | echo v:exception | endtry
try | execute "normal 2"|execute "normal 0" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap 0 x| catch | echo v:exception | endtry
try | execute "normal 3l0" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap 0 x| catch | echo v:exception | endtry
try | execute "normal d0" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap 1 x| catch | echo v:exception | endtry
try | execute "normal 1" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap 1 x| catch | echo v:exception | endtry
try | execute "normal 21" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | execute "normal 2x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | execute "normal 2dx" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | execute "normal d2x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | execute "normal \"ax" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | execute "normal \"a2x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <C-A> x| catch | echo v:exception | endtry
try | execute "normal \<C-A>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x <Plug>(do)x| catch | echo v:exception | endtry
try | nnoremap <Plug>(do) dd| catch | echo v:exception | endtry
try | nnoremap x ix<Esc>| catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x <Plug>(do)| catch | echo v:exception | endtry
try | nmap <Plug>(do) dd| catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x y<Plug>(do)| catch | echo v:exception | endtry
try | nmap <Plug>(do) dd| catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | let @a="x" | catch | echo v:exception | endtry
try | execute "normal @a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | let @a="x" | catch | echo v:exception | endtry
try | execute "normal 2@a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | let @a="x" | catch | echo v:exception | endtry
try | call feedkeys("@a", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | let @a="x" | catch | echo v:exception | endtry
try | call feedkeys("@a", "xn") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | let @a="x" | catch | echo v:exception | endtry
try | call feedkeys("@a", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | nnoremap @ <Nop>| catch | echo v:exception | endtry
try | let @a="x" | catch | echo v:exception | endtry
try | call feedkeys("@a", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | let @a="xx" | catch | echo v:exception | endtry
try | call feedkeys("@@", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | let @a="xx" | catch | echo v:exception | endtry
try | call feedkeys("@a@@", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | let @a="x" | catch | echo v:exception | endtry
try | call feedkeys("@a:normal x\<CR>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X x| catch | echo v:exception | endtry
try | execute "normal X." | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X dd| catch | echo v:exception | endtry
try | execute "normal X." | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X dd| catch | echo v:exception | endtry
try | execute "normal Xj." | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X ix\<Esc>| catch | echo v:exception | endtry
try | execute "normal X." | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X ix\<Esc>| catch | echo v:exception | endtry
try | execute "normal X3." | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X ix\<Esc>| catch | echo v:exception | endtry
try | execute "normal Xj." | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X ix\<Esc>| catch | echo v:exception | endtry
try | execute "normal X.u" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X ix\<Esc>| catch | echo v:exception | endtry
try | execute "normal Xu" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X ix\<Esc>| catch | echo v:exception | endtry
try | nnoremap Y X| catch | echo v:exception | endtry
try | execute "normal Y." | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X xx| catch | echo v:exception | endtry
try | execute "normal X." | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X <Cmd>normal! x<CR>| catch | echo v:exception | endtry
try | execute "normal X." | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap X :s/a/b/<CR>| catch | echo v:exception | endtry
try | execute "normal X." | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap . x| catch | echo v:exception | endtry
try | execute "normal x." | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x .| catch | echo v:exception | endtry
try | execute "normal dd" | catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a :normal! x<CR>| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a :normal x<CR>| catch | echo v:exception | endtry
try | nnoremap x dd| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a :normal! x<CR>| catch | echo v:exception | endtry
try | nnoremap x dd| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | nnoremap a :execute "normal x"<CR>| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | execute "normal x" | execute "normal! x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab x| catch | echo v:exception | endtry
try | execute "normal a" | execute "normal b" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab x| catch | echo v:exception | endtry
try | execute "normal ab" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab x| catch | echo v:exception | endtry
try | execute "normal ab" | execute "normal b" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab x| catch | echo v:exception | endtry
try | execute "normal ajb" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab x| catch | echo v:exception | endtry
try | %normal ab | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap ab x| catch | echo v:exception | endtry
try | %normal! ab | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | %normal x | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | 2,3normal x | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | g/^/normal x | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | g/^/normal! x | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x dd| catch | echo v:exception | endtry
try | g/^/normal xx | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x A!\<Esc>| catch | echo v:exception | endtry
try | g/^/normal x | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x A!<Esc>| catch | echo v:exception | endtry
try | g/^/normal x | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x <Nop>| catch | echo v:exception | endtry
try | g/^/normal xx | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <C-X> x| catch | echo v:exception | endtry
try | execute "normal \<C-X>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a "x"| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a "dd"| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a line(".") == 1 ? "dd" : "x"| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a line(".") == 1 ? "dd" : "x"| catch | echo v:exception | endtry
try | execute "normal ja" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a ""| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a nonexistent()| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a 1/0| catch | echo v:exception | endtry
try | execute "normal ax" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a 3| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a "ix\<Esc>"| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a "ix<Esc>"| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a "\<C-V>x"| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a "a"| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a "b"| catch | echo v:exception | endtry
try | nnoremap b x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a "b"| catch | echo v:exception | endtry
try | nnoremap <buffer> b x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a g:x| catch | echo v:exception | endtry
try | let g:x = "dd"| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | let g:x = "dd"| catch | echo v:exception | endtry
try | nnoremap <expr> a g:x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a "x" . "x"| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a getline(1)[0:1]| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a execute("let g:y = 5") . "x"| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo g:y

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | let mapleader = ","| catch | echo v:exception | endtry
try | nnoremap <Leader>x dd| catch | echo v:exception | endtry
try | execute "normal ,x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | let mapleader = ","| catch | echo v:exception | endtry
try | nnoremap <Leader>x dd| catch | echo v:exception | endtry
try | execute "normal \\x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Leader>x dd| catch | echo v:exception | endtry
try | execute "normal \\x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Leader>x dd| catch | echo v:exception | endtry
try | let mapleader = ","| catch | echo v:exception | endtry
try | execute "normal \\x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <LocalLeader>x dd| catch | echo v:exception | endtry
try | execute "normal \\x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Plug>(do) dd| catch | echo v:exception | endtry
try | nmap x <Plug>(do)| catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Plug>(do) dd| catch | echo v:exception | endtry
try | nnoremap x <Plug>(do)| catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Plug>(do) dd| catch | echo v:exception | endtry
try | nmap <script> x <Plug>(do)| catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <script> <Plug>(do) dd| catch | echo v:exception | endtry
try | nmap x <Plug>(do)| catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Plug>(do) dd| catch | echo v:exception | endtry
try | nmap x <Plug>(dont)| catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nmap x <Plug>| catch | echo v:exception | endtry
try | execute "normal xx" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nmap x <Plug>y| catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x <Ignore>dd| catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap x <SNR>y| catch | echo v:exception | endtry
try | execute "normal x" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nmap <script> a b| catch | echo v:exception | endtry
try | nmap b x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nmap <script> a b| catch | echo v:exception | endtry
try | nmap <script> b x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <script> a b| catch | echo v:exception | endtry
try | nnoremap b x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nmap <silent> a x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nmap <unique> a x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a :let g:z = 1<CR>| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo g:z

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a :let g:z = 1<CR>x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo g:z

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a :let g:z = 1| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo g:z

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a :let g:z = 1<Esc>x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo get(g:, 'z', 0)

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a :<C-U>let g:z = 1<CR>| catch | echo v:exception | endtry
try | execute "normal 3a" | catch | echo v:exception | endtry
echo g:z

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a :<C-U>let g:z = v:count1<CR>| catch | echo v:exception | endtry
try | execute "normal 2a" | catch | echo v:exception | endtry
echo g:z

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a v:count| catch | echo v:exception | endtry
try | execute "normal 2a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a "ay| catch | echo v:exception | endtry
try | execute "normal 2a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | execute "normal 2a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a x| catch | echo v:exception | endtry
try | execute "normal \"b2ayy" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a :| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a <C-V>| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a <C-V>x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a <Esc>| catch | echo v:exception | endtry
try | execute "normal ia" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a <Esc>| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Esc> x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Esc> x| catch | echo v:exception | endtry
try | execute "normal i\<Esc>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <CR> x| catch | echo v:exception | endtry
try | execute "normal \<CR>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <BS> x| catch | echo v:exception | endtry
try | execute "normal \<BS>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <BS> x| catch | echo v:exception | endtry
try | execute "normal \<C-H>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <C-H> x| catch | echo v:exception | endtry
try | execute "normal \<BS>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <C-H> x| catch | echo v:exception | endtry
try | execute "normal \<C-H>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Space> x| catch | echo v:exception | endtry
try | execute "normal  " | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Space> x| catch | echo v:exception | endtry
try | execute "normal \<Space>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Left> x| catch | echo v:exception | endtry
try | execute "normal \<Left>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Left> x| catch | echo v:exception | endtry
try | execute "normal h" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap h x| catch | echo v:exception | endtry
try | execute "normal \<Left>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Down> x| catch | echo v:exception | endtry
try | execute "normal \<Down>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Home> x| catch | echo v:exception | endtry
try | execute "normal \<Home>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <C-Home> x| catch | echo v:exception | endtry
try | execute "normal \<C-Home>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Del> x| catch | echo v:exception | endtry
try | execute "normal \<Del>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <PageDown> x| catch | echo v:exception | endtry
try | execute "normal \<PageDown>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <F1> x| catch | echo v:exception | endtry
try | execute "normal \<F1>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <M-a> x| catch | echo v:exception | endtry
try | execute "normal \<M-a>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <S-Left> x| catch | echo v:exception | endtry
try | execute "normal \<S-Left>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <C-Left> x| catch | echo v:exception | endtry
try | execute "normal \<C-Left>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <S-F1> x| catch | echo v:exception | endtry
try | execute "normal \<S-F1>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <C-S-Right> x| catch | echo v:exception | endtry
try | execute "normal \<C-S-Right>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Insert> x| catch | echo v:exception | endtry
try | execute "normal \<Insert>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <F1> x| catch | echo v:exception | endtry
try | call feedkeys("\<F1>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <M-b> x| catch | echo v:exception | endtry
try | call feedkeys("\<M-b>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <F2> x| catch | echo v:exception | endtry
try | call feedkeys("\<F7>", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <F6> x| catch | echo v:exception | endtry
try | execute "normal! \<F6>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Plug>(do) dd| catch | echo v:exception | endtry
try | execute "normal \<Plug>(do)" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Plug>(do) dd| catch | echo v:exception | endtry
try | execute "normal! \<Plug>(do)" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Plug>(do) dd| catch | echo v:exception | endtry
try | call feedkeys("\<Plug>(do)", "xt") | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <Plug>(do) dd| catch | echo v:exception | endtry
try | execute "normal \<Plug>(dont)" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a <Cmd>let g:z = 3<CR>| catch | echo v:exception | endtry
try | execute "normal \<Cmd>let g:z = 4\<CR>" | catch | echo v:exception | endtry
echo g:z

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap a <Cmd>let g:z = 3<CR>| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo g:z

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | execute "normal \<F6>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap <F1> z| catch | echo v:exception | endtry
try | execute "normal i\<F1>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | inoremap <M-x> z| catch | echo v:exception | endtry
try | execute "normal i\<M-x>" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | cnoremap <F1> z| catch | echo v:exception | endtry
try | execute "normal :let g:q = '\<F1>'\<CR>" | catch | echo v:exception | endtry
echo g:q

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <F1> x| catch | echo v:exception | endtry
try | let g:s = "\<F1>" | catch | echo v:exception | endtry
try | execute "normal \<F1>" | catch | echo v:exception | endtry
echo g:s

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | let g:s = "\<F1>" | catch | echo v:exception | endtry
echo g:s

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | let g:s = "\<M-a>" | catch | echo v:exception | endtry
echo g:s

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | let g:s = "\<C-Left>" | catch | echo v:exception | endtry
echo g:s

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | let g:s = "\<S-Tab>" | catch | echo v:exception | endtry
echo g:s

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | let g:s = "\<Del>" | catch | echo v:exception | endtry
echo g:s

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | let g:s = "a\<Left>b" | catch | echo v:exception | endtry
echo g:s

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | let g:s = "\<Plug>" | catch | echo v:exception | endtry
echo g:s

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | let g:s = "\<Cmd>" | catch | echo v:exception | endtry
echo g:s

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | let g:s = "\<SNR>" | catch | echo v:exception | endtry
echo g:s

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | let g:s = "\<C-A-S-Left>" | catch | echo v:exception | endtry
echo g:s

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a "\<F6>"| catch | echo v:exception | endtry
try | nnoremap <F6> x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a "\<M-b>"| catch | echo v:exception | endtry
try | nnoremap <M-b> x| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a "\<Plug>(do)"| catch | echo v:exception | endtry
try | nnoremap <Plug>(do) dd| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a setline(1, "z")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a append(1, "z")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a execute("normal x")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a execute("normal! x")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a execute("s/a/b/")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a execute("new")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a execute("undo")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a execute("edit zz")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a execute("let g:q = 1")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a execute("echo 1")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a feedkeys("x")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a execute("1,2join")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a execute("1t.")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a execute("sort")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a execute("enew")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a execute("bnext")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a setreg("a", "x")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a cursor(2, 1)| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a execute("2")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a getline(1) . "x"| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a "x" . execute("2")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a [1]| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a {}| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a 1.5| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a v:true| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a v:false| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a v:null| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a 5| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a -5| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a "x"| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a ""| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a 0| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a []| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a function("tr")| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
try | nnoremap <expr> a 0z41| catch | echo v:exception | endtry
try | execute "normal a" | catch | echo v:exception | endtry
echo v:errmsg

echo getline(1,'$') [line('.'), col('.')] mode() @"

"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
xnoremap @ :<C-u>call <SID>F()<CR>
try | execute "normal V@" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'q', 'none') v:errmsg
echo getline(1,'$') [line('.'), col('.')] mode() @"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
nnoremap @ :call <SID>F()<CR>
try | execute "normal @" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'q', 'none') v:errmsg
echo getline(1,'$') [line('.'), col('.')] mode() @"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
nnoremap @ :call <SID>F()<CR>
try | execute "normal 2@" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'q', 'none') v:errmsg
echo getline(1,'$') [line('.'), col('.')] mode() @"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
nmap @ :call <lt>SID>F()<CR>
try | execute "normal @" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'q', 'none') v:errmsg
echo getline(1,'$') [line('.'), col('.')] mode() @"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
nnoremap <silent> @ :<C-u>call <SID>F()<CR>
try | execute "normal @" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'q', 'none') v:errmsg
echo getline(1,'$') [line('.'), col('.')] mode() @"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
inoremap @ <SID>
try | execute "normal i@" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'q', 'none') v:errmsg
echo getline(1,'$') [line('.'), col('.')] mode() @"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
inoremap @ <Plug>x
try | execute "normal i@" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'q', 'none') v:errmsg
echo getline(1,'$') [line('.'), col('.')] mode() @"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
cnoremap @ <Plug>x
try | execute "execute \"normal :echo '@\\<CR>\"" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'q', 'none') v:errmsg
echo getline(1,'$') [line('.'), col('.')] mode() @"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
nnoremap @ <Plug>x
try | execute "normal @" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'q', 'none') v:errmsg
echo getline(1,'$') [line('.'), col('.')] mode() @"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
nnoremap @ <Plug>xdd
try | execute "normal @" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'q', 'none') v:errmsg
echo getline(1,'$') [line('.'), col('.')] mode() @"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
nnoremap @ <SID>dd
try | execute "normal @" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'q', 'none') v:errmsg
echo getline(1,'$') [line('.'), col('.')] mode() @"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
nnoremap @ <Ignore>dd
try | execute "normal @" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'q', 'none') v:errmsg
echo getline(1,'$') [line('.'), col('.')] mode() @"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
inoremap @ <Ignore>x
try | execute "normal i@" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'q', 'none') v:errmsg
echo getline(1,'$') [line('.'), col('.')] mode() @"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
cnoremap @ <Ignore>x
try | execute "execute \"normal :let g:q = '@\\<CR>\"" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'q', 'none') v:errmsg
echo getline(1,'$') [line('.'), col('.')] mode() @"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
nnoremap @ :let g:q = '<Plug>'<CR>
try | execute "normal @" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none') get(g:, 'q', 'none') v:errmsg
echo getline(1,'$') [line('.'), col('.')] mode() @"
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
try | execute "call s:F()" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none')
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
try | execute "call <SID>F()" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none')
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
try | execute "call <SNR>1_F()" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none')
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
try | execute "call <snr>1_F()" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none')
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
try | execute "call <SID>F() | call <SID>F()" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none')
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
try | execute "call <SID>Nope()" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none')
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
try | execute "call <SNR>2_F()" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none')
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
try | execute "call <SID>" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none')
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
try | execute "call <SID>(" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none')
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
try | execute "call <SNR>1_F ()" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none')
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
try | execute "call <SID>F(" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none')
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
try | execute "let g:r = <SID>F()" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none')
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
try | execute "echo <SID>F()" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none')
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
try | execute "echo function('<SNR>1_F')()" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none')
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
try | execute "let X = function('<SID>F') | call X()" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none')
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
try | execute "call <SID>F()x" | catch | echo v:exception | endtry
echo get(g:, 'z', 'none')
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
call setline(1, ["a","b","c","d"])
normal gg
try | execute "normal 2:\<Esc>" | catch | echo v:exception | endtry
echo get(g:, "z", "none") line(".") mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
call setline(1, ["a","b","c","d"])
normal gg
try | execute "normal 1:\<Esc>" | catch | echo v:exception | endtry
echo get(g:, "z", "none") line(".") mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
call setline(1, ["a","b","c","d"])
normal gg
try | execute "normal 3:\<Esc>" | catch | echo v:exception | endtry
echo get(g:, "z", "none") line(".") mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
call setline(1, ["a","b","c","d"])
normal gg
try | execute "normal 9:\<Esc>" | catch | echo v:exception | endtry
echo get(g:, "z", "none") line(".") mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
call setline(1, ["a","b","c","d"])
normal gg
try | execute "normal 2:\<C-U>\<Esc>" | catch | echo v:exception | endtry
echo get(g:, "z", "none") line(".") mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
call setline(1, ["a","b","c","d"])
normal gg
try | execute "normal 2:\<C-U>call <SID>F()\<CR>\<Esc>" | catch | echo v:exception | endtry
echo get(g:, "z", "none") line(".") mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
call setline(1, ["a","b","c","d"])
normal gg
try | execute "normal 3:call s:F()\<CR>\<Esc>" | catch | echo v:exception | endtry
echo get(g:, "z", "none") line(".") mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
call setline(1, ["a","b","c","d"])
normal gg
try | execute "normal 1:call s:F()\<CR>\<Esc>" | catch | echo v:exception | endtry
echo get(g:, "z", "none") line(".") mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
call setline(1, ["a","b","c","d"])
normal gg
try | execute "normal :call s:F()\<CR>\<Esc>" | catch | echo v:exception | endtry
echo get(g:, "z", "none") line(".") mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one'])
normal gg0
function! s:F()
  let g:z = get(g:, 'z', 0) + 9
endfunction
call setline(1, ["a","b","c","d"])
normal gg
try | execute "normal 5:call s:F()\<CR>\<Esc>" | catch | echo v:exception | endtry
echo get(g:, "z", "none") line(".") mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
nnoremap <expr> Q Log('Q')
execute "normal 3Q"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
nnoremap <expr> Q Log('Q')
execute "normal Q"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
nnoremap <expr> Q Log('Q')
execute "normal 3jQ"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
nnoremap <expr> Q Log('Q')
execute "normal 3j2Q"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
nnoremap <expr> Q Log('Q')
execute "normal 3jQ2jQ"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
nnoremap <expr> Q Log('Q')
onoremap <expr> Q Log('o') .. 'j'
execute "normal 2dQ"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
nnoremap <expr> Q Log('Q')
onoremap <expr> Q Log('o') .. 'j'
execute "normal 2d3Q"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
nnoremap <expr> Q Log('Q')
onoremap <expr> Q Log('o') .. 'j'
execute "normal d2Q"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
nnoremap <expr> Q Log('Q')
execute "normal 2\"a3Q"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
xnoremap <expr> Q Log('x')
execute "normal v3Q\<Esc>"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
xnoremap <expr> Q Log('x')
execute "normal 3vQ\<Esc>"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
xnoremap <expr> Q Log('x')
execute "normal v2jQ4Q\<Esc>"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
xnoremap <expr> Q Log('x') .. 'j'
execute "normal Vj3Q\<Esc>"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
nnoremap <expr> Q Log('Q')
nnoremap <expr> W Log('W') .. 'l'
execute "normal 4WQ"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
nnoremap <expr> Q Log('Q')
execute "normal 5xQ"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
nnoremap <expr> Q Log('Q')
execute "normal 2iab\<Esc>Q"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
nnoremap <expr> Q Log('Q')
inoremap <expr> Q Log('i')
execute "normal 3iQ\<Esc>"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
nnoremap <expr> Q Log('Q')
execute "normal 3x"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
execute "normal Q"
echo string(g:log) v:count v:prevcount
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
nnoremap <expr> Q Log('Q')
execute "normal 2"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
execute "normal Q"
echo string(g:log) v:count v:prevcount
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['abc def ghi', 'second line here', 'third', 'fourth one', 'five', 'six', 'seven'])
normal gg0
let g:log = []
function! Log(k)
  call add(g:log, a:k .. ':' .. v:count .. '/' .. v:count1 .. '/' .. v:prevcount)
  return ''
endfunction
nnoremap <expr> Q Log('Q')
execute "normal 2x.Q"
echo string(g:log) v:count v:count1 v:prevcount line('.') col('.') mode()
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twentyone twentytwo twentythree twentyfour twentyfive', 'abcdefghijklmnopqrstuvwxyz0123456789', 'l3', 'l4', 'l5', 'l6', 'l7', 'l8', 'l9', 'l10'])
normal gg0
let @a = '' | let @b = ''
execute "normal j2\"a3x"
echo getline(1,'$') @a @b line('.') col('.') v:count
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twentyone twentytwo twentythree twentyfour twentyfive', 'abcdefghijklmnopqrstuvwxyz0123456789', 'l3', 'l4', 'l5', 'l6', 'l7', 'l8', 'l9', 'l10'])
normal gg0
let @a = '' | let @b = ''
execute "normal j2\"a\"a3x"
echo getline(1,'$') @a @b line('.') col('.') v:count
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twentyone twentytwo twentythree twentyfour twentyfive', 'abcdefghijklmnopqrstuvwxyz0123456789', 'l3', 'l4', 'l5', 'l6', 'l7', 'l8', 'l9', 'l10'])
normal gg0
let @a = '' | let @b = ''
execute "normal j\"a2\"b3x"
echo getline(1,'$') @a @b line('.') col('.') v:count
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twentyone twentytwo twentythree twentyfour twentyfive', 'abcdefghijklmnopqrstuvwxyz0123456789', 'l3', 'l4', 'l5', 'l6', 'l7', 'l8', 'l9', 'l10'])
normal gg0
let @a = '' | let @b = ''
execute "normal 2\"a3d4w"
echo getline(1,'$') @a @b line('.') col('.') v:count
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twentyone twentytwo twentythree twentyfour twentyfive', 'abcdefghijklmnopqrstuvwxyz0123456789', 'l3', 'l4', 'l5', 'l6', 'l7', 'l8', 'l9', 'l10'])
normal gg0
let @a = '' | let @b = ''
execute "normal 2\"a3dw"
echo getline(1,'$') @a @b line('.') col('.') v:count
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twentyone twentytwo twentythree twentyfour twentyfive', 'abcdefghijklmnopqrstuvwxyz0123456789', 'l3', 'l4', 'l5', 'l6', 'l7', 'l8', 'l9', 'l10'])
normal gg0
let @a = '' | let @b = ''
execute "normal j2\"a3x."
echo getline(1,'$') @a @b line('.') col('.') v:count
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twentyone twentytwo twentythree twentyfour twentyfive', 'abcdefghijklmnopqrstuvwxyz0123456789', 'l3', 'l4', 'l5', 'l6', 'l7', 'l8', 'l9', 'l10'])
normal gg0
let @a = '' | let @b = ''
execute "normal j2\"a3x2."
echo getline(1,'$') @a @b line('.') col('.') v:count
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twentyone twentytwo twentythree twentyfour twentyfive', 'abcdefghijklmnopqrstuvwxyz0123456789', 'l3', 'l4', 'l5', 'l6', 'l7', 'l8', 'l9', 'l10'])
normal gg0
let @a = '' | let @b = ''
execute "normal 2\"a3dw.\"b."
echo getline(1,'$') @a @b line('.') col('.') v:count
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twentyone twentytwo twentythree twentyfour twentyfive', 'abcdefghijklmnopqrstuvwxyz0123456789', 'l3', 'l4', 'l5', 'l6', 'l7', 'l8', 'l9', 'l10'])
normal gg0
let @a = '' | let @b = ''
execute "normal v2\"a3j\"by"
echo getline(1,'$') @a @b line('.') col('.') v:count
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twentyone twentytwo twentythree twentyfour twentyfive', 'abcdefghijklmnopqrstuvwxyz0123456789', 'l3', 'l4', 'l5', 'l6', 'l7', 'l8', 'l9', 'l10'])
normal gg0
let @a = '' | let @b = ''
execute "normal vj2\"a\"b3y"
echo getline(1,'$') @a @b line('.') col('.') v:count
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twentyone twentytwo twentythree twentyfour twentyfive', 'abcdefghijklmnopqrstuvwxyz0123456789', 'l3', 'l4', 'l5', 'l6', 'l7', 'l8', 'l9', 'l10'])
normal gg0
let @a = '' | let @b = ''
execute "normal Vj\"a2\"b3d"
echo getline(1,'$') @a @b line('.') col('.') v:count
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twentyone twentytwo twentythree twentyfour twentyfive', 'abcdefghijklmnopqrstuvwxyz0123456789', 'l3', 'l4', 'l5', 'l6', 'l7', 'l8', 'l9', 'l10'])
normal gg0
let @a = '' | let @b = ''
execute "normal 2\"a3j"
echo getline(1,'$') @a @b line('.') col('.') v:count
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twentyone twentytwo twentythree twentyfour twentyfive', 'abcdefghijklmnopqrstuvwxyz0123456789', 'l3', 'l4', 'l5', 'l6', 'l7', 'l8', 'l9', 'l10'])
normal gg0
let @a = '' | let @b = ''
execute "normal 2\"a30"
echo getline(1,'$') @a @b line('.') col('.') v:count
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twentyone twentytwo twentythree twentyfour twentyfive', 'abcdefghijklmnopqrstuvwxyz0123456789', 'l3', 'l4', 'l5', 'l6', 'l7', 'l8', 'l9', 'l10'])
normal gg0
let @a = '' | let @b = ''
execute "normal 2\"a3\"b4p"
echo getline(1,'$') @a @b line('.') col('.') v:count
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twentyone twentytwo twentythree twentyfour twentyfive', 'abcdefghijklmnopqrstuvwxyz0123456789', 'l3', 'l4', 'l5', 'l6', 'l7', 'l8', 'l9', 'l10'])
normal gg0
let @a = '' | let @b = ''
let g:log = []
onoremap <expr> Q execute('let g:log += [v:count .. "/" .. v:count1 .. "/" .. v:prevcount]') .. 'w'
execute "normal 2\"a3dQ"
echo string(g:log) getline(1) @a
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twentyone twentytwo twentythree twentyfour twentyfive', 'abcdefghijklmnopqrstuvwxyz0123456789', 'l3', 'l4', 'l5', 'l6', 'l7', 'l8', 'l9', 'l10'])
normal gg0
let @a = '' | let @b = ''
let g:log = []
onoremap <expr> Q execute('let g:log += [v:count .. "/" .. v:count1 .. "/" .. v:prevcount]') .. 'w'
execute "normal 2\"a\"b3d4Q"
echo string(g:log) getline(1) @a @b
"---
mapclear | mapclear!
set ts=8 sw=8 noet nohls so=0
call setline(1, ['one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twentyone twentytwo twentythree twentyfour twentyfive', 'abcdefghijklmnopqrstuvwxyz0123456789', 'l3', 'l4', 'l5', 'l6', 'l7', 'l8', 'l9', 'l10'])
normal gg0
let @a = '' | let @b = ''
let g:log = []
nnoremap <expr> Q execute('let g:log += [v:count .. "/" .. v:count1 .. "/" .. v:prevcount]')
execute "normal 2\"a\"b3Q\"a4Q"
echo string(g:log)
