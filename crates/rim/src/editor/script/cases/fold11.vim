set fdm=expr foldexpr=(v:lnum==1?'>1':'1')
call setline(1,['a'])
let g:a = foldlevel(1)
1d
echo g:a foldlevel(1) foldclosed(1) line('$')
"---
set fdm=expr foldexpr=(v:lnum==1?'>1':'1')
call setline(1,['a'])
let g:a = foldlevel(1)
%d
echo g:a foldlevel(1) foldclosed(1) line('$')
"---
set fdm=expr foldexpr=(v:lnum==1?'>1':'1')
call setline(1,['a'])
let g:a = foldlevel(1)
normal! dd
echo g:a foldlevel(1) foldclosed(1) line('$')
"---
set fdm=expr foldexpr=(v:lnum==1?'>1':'1')
call setline(1,['a','b'])
normal! 1GS
let g:a = foldlevel(1)
1d
echo g:a foldlevel(1) foldclosed(1) line('$')
"---
set fdm=expr foldexpr=(v:lnum==1?'>1':'1')
call setline(1,['a','b'])
normal! 1GS
let g:a = foldlevel(1)
%d
echo g:a foldlevel(1) foldclosed(1) line('$')
"---
set fdm=expr foldexpr=(v:lnum==1?'>1':'1')
call setline(1,['a','b'])
normal! 1GS
let g:a = foldlevel(1)
normal! dd
echo g:a foldlevel(1) foldclosed(1) line('$')
"---
set fdm=expr foldexpr=(v:lnum==1?'>1':'1')
call setline(1,['a','b','c'])
%d
call setline(1,'z')
let g:a = foldlevel(1)
1d
echo g:a foldlevel(1) foldclosed(1) line('$')
"---
set fdm=expr foldexpr=(v:lnum==1?'>1':'1')
call setline(1,['a','b','c'])
%d
call setline(1,'z')
let g:a = foldlevel(1)
%d
echo g:a foldlevel(1) foldclosed(1) line('$')
"---
set fdm=expr foldexpr=(v:lnum==1?'>1':'1')
call setline(1,['a','b','c'])
%d
call setline(1,'z')
let g:a = foldlevel(1)
normal! dd
echo g:a foldlevel(1) foldclosed(1) line('$')
"---
set fdm=expr foldexpr=(v:lnum==1?'>1':'1')
call setline(1,['a','b'])
normal! 1GdG
call setline(1,'z')
let g:a = foldlevel(1)
1d
echo g:a foldlevel(1) foldclosed(1) line('$')
"---
set fdm=expr foldexpr=(v:lnum==1?'>1':'1')
call setline(1,['a','b'])
normal! 1GdG
call setline(1,'z')
let g:a = foldlevel(1)
%d
echo g:a foldlevel(1) foldclosed(1) line('$')
"---
set fdm=expr foldexpr=(v:lnum==1?'>1':'1')
call setline(1,['a','b'])
normal! 1GdG
call setline(1,'z')
let g:a = foldlevel(1)
normal! dd
echo g:a foldlevel(1) foldclosed(1) line('$')
