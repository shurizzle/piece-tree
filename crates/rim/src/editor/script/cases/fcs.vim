split
set fcs=fold:=
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:=
set fcs=fold:=
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
set fcs=fold:=
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
setlocal fcs=fold:-
set fcs=fold:=
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
setlocal fcs=fold:-
set fcs=fold:=
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setlocal fcs=fold:-
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setlocal fcs=fold:-
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:=
setlocal fcs=fold:-
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
setlocal fcs=fold:-
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
setlocal fcs=fold:-
setlocal fcs=fold:-
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
setlocal fcs=fold:-
setlocal fcs=fold:-
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:=
setglobal fcs=fold:+
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
setglobal fcs=fold:+
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
setlocal fcs=fold:-
setglobal fcs=fold:+
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
setlocal fcs=fold:-
setglobal fcs=fold:+
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:*
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:*
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:=
set fcs=fold:*
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
set fcs=fold:*
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
setlocal fcs=fold:-
set fcs=fold:*
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
setlocal fcs=fold:-
set fcs=fold:*
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setlocal fcs=
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setlocal fcs=
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:=
setlocal fcs=
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
setlocal fcs=
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
setlocal fcs=fold:-
setlocal fcs=
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
setlocal fcs=fold:-
setlocal fcs=
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setlocal fcs=foldsep:x
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setlocal fcs=foldsep:x
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:=
setlocal fcs=foldsep:x
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
setlocal fcs=foldsep:x
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
setlocal fcs=fold:-
setlocal fcs=foldsep:x
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
setlocal fcs=fold:-
setlocal fcs=foldsep:x
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setlocal fcs<
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setlocal fcs<
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:=
setlocal fcs<
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
setlocal fcs<
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
setlocal fcs=fold:-
setlocal fcs<
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
setlocal fcs=fold:-
setlocal fcs<
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:=
set fcs=
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
set fcs=
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
setlocal fcs=fold:-
set fcs=
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
setlocal fcs=fold:-
set fcs=
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs+=fold:#
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs+=fold:#
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:=
set fcs+=fold:#
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
set fcs+=fold:#
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
setlocal fcs=fold:-
set fcs+=fold:#
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
setlocal fcs=fold:-
set fcs+=fold:#
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setlocal fcs+=foldopen:o
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setlocal fcs+=foldopen:o
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:=
setlocal fcs+=foldopen:o
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
setlocal fcs+=foldopen:o
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
setlocal fcs=fold:-
setlocal fcs+=foldopen:o
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
setlocal fcs=fold:-
setlocal fcs+=foldopen:o
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs&
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs&
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:=
set fcs&
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
set fcs&
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
setlocal fcs=fold:-
set fcs&
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
setlocal fcs=fold:-
set fcs&
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=eob:~
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=eob:~
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:=
setglobal fcs=eob:~
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
setglobal fcs=eob:~
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
setlocal fcs=fold:-
setglobal fcs=eob:~
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
setlocal fcs=fold:-
setglobal fcs=eob:~
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
let &l:fcs = 'fold:L'
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
let &l:fcs = 'fold:L'
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:=
let &l:fcs = 'fold:L'
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
let &l:fcs = 'fold:L'
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
setlocal fcs=fold:-
let &l:fcs = 'fold:L'
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
setlocal fcs=fold:-
let &l:fcs = 'fold:L'
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
let &g:fcs = 'fold:G'
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
let &g:fcs = 'fold:G'
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:=
let &g:fcs = 'fold:G'
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
let &g:fcs = 'fold:G'
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
setlocal fcs=fold:-
let &g:fcs = 'fold:G'
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
setlocal fcs=fold:-
let &g:fcs = 'fold:G'
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
let &fcs = 'fold:B'
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
let &fcs = 'fold:B'
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:=
let &fcs = 'fold:B'
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
let &fcs = 'fold:B'
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
setlocal fcs=fold:-
let &fcs = 'fold:B'
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
setlocal fcs=fold:-
let &fcs = 'fold:B'
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setlocal fcs=fold:xy
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setlocal fcs=fold:xy
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:=
setlocal fcs=fold:xy
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
setlocal fcs=fold:xy
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
setlocal fcs=fold:-
setlocal fcs=fold:xy
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
setlocal fcs=fold:-
setlocal fcs=fold:xy
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=foldsep:|,fold:.
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=foldsep:|,fold:.
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
set fcs=fold:=
set fcs=foldsep:|,fold:.
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
set fcs=fold:=
set fcs=foldsep:|,fold:.
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
"---
split
setglobal fcs=fold:+
setlocal fcs=fold:-
set fcs=foldsep:|,fold:.
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
wincmd w
split
echo &fcs '|' &l:fcs '|' &g:fcs
"---
setglobal fcs=fold:+
setlocal fcs=fold:-
set fcs=foldsep:|,fold:.
silent! split
echo &fcs '|' &l:fcs '|' &g:fcs
silent! wincmd w
echo &fcs '|' &l:fcs '|' &g:fcs
