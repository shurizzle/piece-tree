set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:s/x/y/
call add(g:r, T())
execute "normal! 10Go// x\<Esc>"
call add(g:r, T())
execute "normal! 4GO// x\<Esc>"
call add(g:r, T())
execute "normal! 9GS// y\<Esc>"
call add(g:r, T())
execute "normal! 3GO// x\<Esc>"
call add(g:r, T())
:1d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:2,4m$
call add(g:r, T())
execute "normal! 5GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10GO{\<Esc>"
call add(g:r, S())
execute "normal! 2Go// x\<Esc>"
call add(g:r, S())
execute "normal! 5Go}\<Esc>"
call add(g:r, T())
execute "normal! 7Gdap"
call add(g:r, T())
execute "normal! 9GS\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10GO// x\<Esc>"
call add(g:r, T())
execute "normal! 9Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2Go// x\<Esc>"
call add(g:r, T())
execute "normal! 8Go// x\<Esc>"
call add(g:r, T())
execute "normal! 7GO// x\<Esc>"
call add(g:r, S())
execute "normal! 7Go// x\<Esc>"
call add(g:r, S())
execute "normal! 1GS// y\<Esc>"
call add(g:r, T())
execute "normal! 9Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:m0
call add(g:r, T())
execute "normal! 4GS// y\<Esc>"
call add(g:r, T())
execute "normal! 3Go// x\<Esc>"
call add(g:r, T())
execute "normal! 3GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10G>>"
call add(g:r, S())
execute "normal! 9Gix\<Esc>"
call add(g:r, T())
execute "normal! 12Gx"
call add(g:r, T())
execute "normal! 5Gdap"
call add(g:r, T())
execute "normal! 1Go}\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11Gp"
call add(g:r, S())
execute "normal! 6GO{\<Esc>"
call add(g:r, T())
execute "normal! 6Go## H\<CR>t\<Esc>"
call add(g:r, T())
execute "normal! 8Gdd"
call add(g:r, T())
:2,4m$
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10G3dd"
call add(g:r, S())
execute "normal! 6G2J"
call add(g:r, T())
execute "normal! 7GJ"
call add(g:r, S())
execute "normal! 11Gp"
call add(g:r, T())
execute "normal! 11Gix\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2GJ"
call add(g:r, T())
execute "normal! 6Gx"
call add(g:r, T())
execute "normal! 3GOx\<Esc>"
call add(g:r, T())
execute "normal! 4GS\<Esc>"
call add(g:r, T())
execute "normal! 2Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:3,5d
call add(g:r, T())
execute "normal! 11Go// x\<Esc>"
call add(g:r, T())
execute "normal! 3GS// y\<Esc>"
call add(g:r, T())
execute "normal! 5GS// y\<Esc>"
call add(g:r, T())
execute "normal! 5GS// y\<Esc>"
call add(g:r, T())
execute "normal! 7GO// x\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7GO// x\<Esc>"
call add(g:r, S())
execute "normal! 11Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 4Go// x\<Esc>"
call add(g:r, T())
execute "normal! 2GO// x\<Esc>"
call add(g:r, S())
:%d
call add(g:r, T())
execute "normal! 1GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11Go// x\<Esc>"
call add(g:r, T())
execute "normal! 1Go// x\<Esc>"
call add(g:r, T())
:s/x/y/
call add(g:r, S())
execute "normal! 4Go// x\<Esc>"
call add(g:r, T())
execute "normal! 2GO// x\<Esc>"
call add(g:r, S())
execute "normal! 3Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:1d
call add(g:r, S())
execute "normal! 1Go// x\<Esc>"
call add(g:r, S())
:2,4m$
call add(g:r, S())
execute "normal! 1GOx\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6Gddp"
call add(g:r, T())
execute "normal! 5G2J"
call add(g:r, T())
:$d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:1d
call add(g:r, S())
execute "normal! 1Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 9GS// y\<Esc>"
call add(g:r, T())
execute "normal! 10GS// y\<Esc>"
call add(g:r, S())
execute "normal! 8Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 7GS// y\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10Go// x\<Esc>"
call add(g:r, T())
:1,2t$
call add(g:r, S())
execute "normal! 6Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 2GS// y\<Esc>"
call add(g:r, T())
:$d
call add(g:r, T())
execute "normal! 10Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:m0
call add(g:r, T())
:1d
call add(g:r, S())
execute "normal! 6Go// x\<Esc>"
call add(g:r, S())
execute "normal! 11GS// y\<Esc>"
call add(g:r, T())
execute "normal! 10Go#include <q.h>\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4Go// x\<Esc>"
call add(g:r, T())
execute "normal! 9Go// x\<Esc>"
call add(g:r, T())
execute "normal! 10GO// x\<Esc>"
call add(g:r, S())
:1,2t$
call add(g:r, T())
:1d
call add(g:r, T())
execute "normal! 7Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7Gyyp"
call add(g:r, T())
execute "normal! 10Gdap"
call add(g:r, T())
execute "normal! 11Gddp"
call add(g:r, S())
:s/x/y/
call add(g:r, T())
execute "normal! 12Gdap"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 3Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 9Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 7Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 5GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6GS// y\<Esc>"
call add(g:r, S())
execute "normal! 12GS// y\<Esc>"
call add(g:r, T())
execute "normal! 8Go// x\<Esc>"
call add(g:r, T())
execute "normal! 2GS// y\<Esc>"
call add(g:r, T())
execute "normal! 1GS// y\<Esc>"
call add(g:r, S())
execute "normal! 11Go// x\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 3Gyyp"
call add(g:r, T())
execute "normal! 1Gix\<Esc>"
call add(g:r, S())
execute "normal! 6Gyyp"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:3,5d
call add(g:r, T())
:s/x/y/
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7Gddp"
call add(g:r, T())
:s/x/y/
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:3,5d
call add(g:r, S())
execute "normal! 2GS// y\<Esc>"
call add(g:r, T())
execute "normal! 2Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 8Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9Gdap"
call add(g:r, S())
execute "normal! 9G2J"
call add(g:r, S())
execute "normal! 11GS\<Esc>"
call add(g:r, T())
:1,2t$
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:1,2t$
call add(g:r, T())
execute "normal! 11Go## H\<CR>t\<Esc>"
call add(g:r, T())
execute "normal! 11Gyyp"
call add(g:r, T())
execute "normal! 3GOx\<Esc>"
call add(g:r, S())
execute "normal! 9G>>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7Go// x\<Esc>"
call add(g:r, S())
:3,5d
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2G2J"
call add(g:r, T())
execute "normal! 2Gp"
call add(g:r, T())
execute "normal! 11GJ"
call add(g:r, T())
execute "normal! 12GJ"
call add(g:r, S())
execute "normal! 10Go}\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 3Gddp"
call add(g:r, S())
execute "normal! 3GS\<Esc>"
call add(g:r, S())
:3,5d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7G3dd"
call add(g:r, T())
execute "normal! 5Gox\<C-c>"
call add(g:r, T())
execute "normal! 5Gox\<C-c>"
call add(g:r, S())
execute "normal! 12Gdd"
call add(g:r, S())
execute "normal! 11Gx"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:%d
call add(g:r, S())
execute "normal! 11GS// y\<Esc>"
call add(g:r, S())
execute "normal! 11GO// x\<Esc>"
call add(g:r, S())
execute "normal! 2Go// x\<Esc>"
call add(g:r, S())
execute "normal! 4Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6GO// x\<Esc>"
call add(g:r, S())
execute "normal! 10Go// x\<Esc>"
call add(g:r, T())
:$d
call add(g:r, S())
execute "normal! 4GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:2,4m$
call add(g:r, T())
:%d
call add(g:r, T())
:s/x/y/
call add(g:r, T())
execute "normal! 9GS// y\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12Gddp"
call add(g:r, T())
:2,4m$
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6Go## H\<CR>t\<Esc>"
call add(g:r, T())
:2,4m$
call add(g:r, S())
execute "normal! 6Gp"
call add(g:r, T())
execute "normal! 3GyyP"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11Go// x\<Esc>"
call add(g:r, S())
:1,2t$
call add(g:r, T())
execute "normal! 1Go// x\<Esc>"
call add(g:r, T())
execute "normal! 7Go// x\<Esc>"
call add(g:r, T())
execute "normal! 4GS// y\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4Gx"
call add(g:r, S())
execute "normal! 4Gyyp"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 8Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:$d
call add(g:r, T())
execute "normal! 6Go// x\<Esc>"
call add(g:r, S())
execute "normal! 2Go// x\<Esc>"
call add(g:r, S())
:m0
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 8Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10Gddp"
call add(g:r, S())
execute "normal! 3Go}\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7Gyyp"
call add(g:r, T())
execute "normal! 7G>>"
call add(g:r, T())
execute "normal! 6Go}\<Esc>"
call add(g:r, T())
:s/x/y/
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10Gddp"
call add(g:r, T())
:1,2t$
call add(g:r, T())
execute "normal! 8GOx\<Esc>"
call add(g:r, T())
execute "normal! 2G3dd"
call add(g:r, S())
execute "normal! 11Go// x\<Esc>"
call add(g:r, T())
execute "normal! 8GO{\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:1d
call add(g:r, S())
execute "normal! 5GJ"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:2,4m$
call add(g:r, S())
execute "normal! 3Go// x\<Esc>"
call add(g:r, S())
:%d
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9GyyP"
call add(g:r, T())
:m0
call add(g:r, S())
execute "normal! 2Go## H\<CR>t\<Esc>"
call add(g:r, S())
execute "normal! 2GyyP"
call add(g:r, T())
:s/x/y/
call add(g:r, T())
:m0
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11GO{\<Esc>"
call add(g:r, S())
execute "normal! 10GO{\<Esc>"
call add(g:r, T())
:2,4m$
call add(g:r, T())
execute "normal! 11GOx\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9G2J"
call add(g:r, T())
execute "normal! 2Go## H\<CR>t\<Esc>"
call add(g:r, T())
:$d
call add(g:r, S())
execute "normal! 7GO{\<Esc>"
call add(g:r, S())
execute "normal! 6Gyyp"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12GS// y\<Esc>"
call add(g:r, T())
execute "normal! 7Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 7GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 1Gyyp"
call add(g:r, S())
:1,2t$
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:%d
call add(g:r, T())
execute "normal! 1Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 12Go#include <q.h>\<Esc>"
call add(g:r, S())
:3,5d
call add(g:r, T())
execute "normal! 4GO// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7GA {\<Esc>"
call add(g:r, T())
execute "normal! 9Gx"
call add(g:r, T())
execute "normal! 5GA {\<Esc>"
call add(g:r, S())
execute "normal! 6GA {\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:1,2t$
call add(g:r, T())
:2,4m$
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6Go// x\<Esc>"
call add(g:r, T())
:2,4m$
call add(g:r, T())
execute "normal! 6Go// x\<Esc>"
call add(g:r, T())
execute "normal! 2GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 5G3dd"
call add(g:r, S())
:2,4m$
call add(g:r, T())
execute "normal! 3GS\<Esc>"
call add(g:r, S())
execute "normal! 12Go}\<Esc>"
call add(g:r, T())
execute "normal! 6G>>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:s/x/y/
call add(g:r, T())
:s/x/y/
call add(g:r, T())
execute "normal! 10Gdap"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2Gp"
call add(g:r, T())
:$d
call add(g:r, T())
execute "normal! 5GO{\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:2,4m$
call add(g:r, T())
execute "normal! 4GS// y\<Esc>"
call add(g:r, T())
execute "normal! 1Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 2GS// y\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:m0
call add(g:r, T())
:s/x/y/
call add(g:r, T())
execute "normal! 5G2J"
call add(g:r, S())
execute "normal! 7G3dd"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6Go## H\<CR>t\<Esc>"
call add(g:r, T())
execute "normal! 1Gp"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4GOx\<Esc>"
call add(g:r, T())
execute "normal! 12GJ"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 8GS// y\<Esc>"
call add(g:r, T())
execute "normal! 9Go// x\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:1,2t$
call add(g:r, T())
execute "normal! 11GS// y\<Esc>"
call add(g:r, T())
:1d
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11GO// x\<Esc>"
call add(g:r, S())
:1,2t$
call add(g:r, T())
:m0
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 3GJ"
call add(g:r, S())
execute "normal! 7G2J"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 3GS// y\<Esc>"
call add(g:r, S())
:s/x/y/
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9GO{\<Esc>"
call add(g:r, T())
execute "normal! 9G>>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7GyyP"
call add(g:r, T())
execute "normal! 12Gyyp"
call add(g:r, T())
execute "normal! 3G3dd"
call add(g:r, T())
execute "normal! 3Go// x\<Esc>"
call add(g:r, T())
execute "normal! 7Go## H\<CR>t\<Esc>"
call add(g:r, S())
:2,4m$
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 10GS// y\<Esc>"
call add(g:r, T())
:%d
call add(g:r, T())
execute "normal! 10Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 6Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 5Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 5GS// y\<Esc>"
call add(g:r, T())
execute "normal! 8Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 3GS// y\<Esc>"
call add(g:r, T())
:1d
call add(g:r, T())
execute "normal! 10Go#include <q.h>\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:m0
call add(g:r, T())
execute "normal! 1GS// y\<Esc>"
call add(g:r, S())
execute "normal! 7Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 9Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 11Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:$d
call add(g:r, S())
execute "normal! 3GOx\<Esc>"
call add(g:r, S())
execute "normal! 5GyyP"
call add(g:r, S())
:$d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4GO{\<Esc>"
call add(g:r, T())
execute "normal! 2Gdap"
call add(g:r, T())
:1,2t$
call add(g:r, T())
execute "normal! 4GJ"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7Go// x\<Esc>"
call add(g:r, T())
execute "normal! 3GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 11Go// x\<Esc>"
call add(g:r, S())
execute "normal! 12Go#include <q.h>\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11Go// x\<Esc>"
call add(g:r, T())
execute "normal! 7GO// x\<Esc>"
call add(g:r, T())
:1d
call add(g:r, S())
:2,4m$
call add(g:r, T())
execute "normal! 10Go// x\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6GS// y\<Esc>"
call add(g:r, T())
execute "normal! 4GO// x\<Esc>"
call add(g:r, T())
execute "normal! 10GO// x\<Esc>"
call add(g:r, T())
execute "normal! 10Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 10GO// x\<Esc>"
call add(g:r, T())
:1d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:m0
call add(g:r, T())
:1d
call add(g:r, S())
execute "normal! 1Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:$d
call add(g:r, T())
:3,5d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6GJ"
call add(g:r, S())
:s/x/y/
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4Go#include <q.h>\<Esc>"
call add(g:r, T())
:1d
call add(g:r, T())
execute "normal! 10GO// x\<Esc>"
call add(g:r, T())
execute "normal! 6Go// x\<Esc>"
call add(g:r, S())
execute "normal! 8GS// y\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11GS// y\<Esc>"
call add(g:r, S())
execute "normal! 9GS// y\<Esc>"
call add(g:r, T())
execute "normal! 10GS// y\<Esc>"
call add(g:r, S())
:1d
call add(g:r, T())
execute "normal! 3Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 3Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10Go#include <q.h>\<Esc>"
call add(g:r, T())
:m0
call add(g:r, T())
execute "normal! 9Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 5Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12G2J"
call add(g:r, T())
execute "normal! 10Gyyp"
call add(g:r, S())
execute "normal! 4GS\<Esc>"
call add(g:r, T())
execute "normal! 6G>>"
call add(g:r, S())
execute "normal! 12Gox\<C-c>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9GS\<Esc>"
call add(g:r, T())
:2,4m$
call add(g:r, T())
execute "normal! 4Gyyp"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2GS// y\<Esc>"
call add(g:r, T())
execute "normal! 7Go#include <q.h>\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:3,5d
call add(g:r, S())
:m0
call add(g:r, T())
execute "normal! 3Gix\<Esc>"
call add(g:r, T())
execute "normal! 3Gix\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:3,5d
call add(g:r, T())
execute "normal! 2Go// x\<Esc>"
call add(g:r, T())
:m0
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 3Gyyp"
call add(g:r, S())
execute "normal! 5Gdap"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11GS\<Esc>"
call add(g:r, T())
execute "normal! 7Gix\<Esc>"
call add(g:r, T())
execute "normal! 10Gddp"
call add(g:r, S())
:1,2t$
call add(g:r, T())
execute "normal! 4Gp"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11Go#include <q.h>\<Esc>"
call add(g:r, S())
:%d
call add(g:r, T())
:1d
call add(g:r, T())
execute "normal! 2Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:m0
call add(g:r, T())
:2,4m$
call add(g:r, T())
:1d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 3Gdd"
call add(g:r, S())
execute "normal! 12Go}\<Esc>"
call add(g:r, S())
:$d
call add(g:r, T())
execute "normal! 6GJ"
call add(g:r, S())
execute "normal! 7Gdd"
call add(g:r, T())
execute "normal! 11G3dd"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:2,4m$
call add(g:r, T())
:1,2t$
call add(g:r, T())
execute "normal! 7Go#include <q.h>\<Esc>"
call add(g:r, T())
:%d
call add(g:r, T())
:1d
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9Gix\<Esc>"
call add(g:r, T())
execute "normal! 10Gddp"
call add(g:r, T())
execute "normal! 4Gdap"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 3GO{\<Esc>"
call add(g:r, T())
execute "normal! 5GS\<Esc>"
call add(g:r, T())
:1,2t$
call add(g:r, T())
execute "normal! 3Gx"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 8Gx"
call add(g:r, T())
execute "normal! 7Gdd"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:s/x/y/
call add(g:r, S())
:3,5d
call add(g:r, T())
execute "normal! 8Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 5Go// x\<Esc>"
call add(g:r, T())
execute "normal! 1Go// x\<Esc>"
call add(g:r, T())
:m0
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:1,2t$
call add(g:r, S())
execute "normal! 5Gdap"
call add(g:r, T())
:m0
call add(g:r, T())
execute "normal! 2Go}\<Esc>"
call add(g:r, T())
execute "normal! 9Gddp"
call add(g:r, T())
execute "normal! 10Gdd"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12Gix\<Esc>"
call add(g:r, S())
execute "normal! 11Gix\<Esc>"
call add(g:r, T())
execute "normal! 7Gox\<C-c>"
call add(g:r, S())
execute "normal! 10Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4GS// y\<Esc>"
call add(g:r, S())
execute "normal! 11GO// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10GS\<Esc>"
call add(g:r, T())
execute "normal! 1G2J"
call add(g:r, T())
execute "normal! 7G2J"
call add(g:r, T())
execute "normal! 9Gx"
call add(g:r, S())
:%d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2GS// y\<Esc>"
call add(g:r, T())
execute "normal! 9GS// y\<Esc>"
call add(g:r, T())
:1d
call add(g:r, S())
execute "normal! 12GO// x\<Esc>"
call add(g:r, S())
:m0
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:%d
call add(g:r, T())
execute "normal! 3Go}\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11GS// y\<Esc>"
call add(g:r, T())
execute "normal! 8Go// x\<Esc>"
call add(g:r, T())
execute "normal! 10Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2GyyP"
call add(g:r, T())
:%d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 5GO// x\<Esc>"
call add(g:r, T())
:1d
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10GOx\<Esc>"
call add(g:r, T())
execute "normal! 5Gp"
call add(g:r, T())
execute "normal! 4G>>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:1d
call add(g:r, T())
execute "normal! 9GyyP"
call add(g:r, T())
execute "normal! 5G2J"
call add(g:r, T())
:1d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:m0
call add(g:r, T())
execute "normal! 1Gyyp"
call add(g:r, T())
execute "normal! 3Gx"
call add(g:r, T())
:$d
call add(g:r, T())
execute "normal! 7G3dd"
call add(g:r, T())
execute "normal! 8GO{\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:1,2t$
call add(g:r, T())
execute "normal! 8Gix\<Esc>"
call add(g:r, T())
execute "normal! 4GO{\<Esc>"
call add(g:r, T())
execute "normal! 12G2J"
call add(g:r, T())
:$d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:m0
call add(g:r, T())
execute "normal! 4G>>"
call add(g:r, S())
execute "normal! 3Gyyp"
call add(g:r, T())
execute "normal! 5G3dd"
call add(g:r, S())
execute "normal! 1Gx"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 3Go// x\<Esc>"
call add(g:r, T())
execute "normal! 8Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11G>>"
call add(g:r, T())
:m0
call add(g:r, T())
:m0
call add(g:r, T())
:$d
call add(g:r, S())
execute "normal! 1GO{\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 8Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 1GO// x\<Esc>"
call add(g:r, T())
execute "normal! 1GO// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9Go}\<Esc>"
call add(g:r, T())
execute "normal! 10GA {\<Esc>"
call add(g:r, T())
execute "normal! 4Gyyp"
call add(g:r, T())
execute "normal! 8Gddp"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 3GA {\<Esc>"
call add(g:r, T())
:1d
call add(g:r, T())
execute "normal! 8Gddp"
call add(g:r, T())
execute "normal! 4GJ"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 8Go// x\<Esc>"
call add(g:r, T())
execute "normal! 9Go## H\<CR>t\<Esc>"
call add(g:r, T())
execute "normal! 8G>>"
call add(g:r, T())
execute "normal! 12GyyP"
call add(g:r, T())
:m0
call add(g:r, T())
execute "normal! 7Gyyp"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10Gix\<Esc>"
call add(g:r, S())
execute "normal! 4Gx"
call add(g:r, T())
execute "normal! 2GA {\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:s/x/y/
call add(g:r, T())
execute "normal! 1Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 8Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 4Go// x\<Esc>"
call add(g:r, S())
execute "normal! 6Go// x\<Esc>"
call add(g:r, T())
execute "normal! 3Go// x\<Esc>"
call add(g:r, T())
:m0
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9G>>"
call add(g:r, S())
:%d
call add(g:r, T())
execute "normal! 3GS\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 3GS// y\<Esc>"
call add(g:r, T())
execute "normal! 7Go// x\<Esc>"
call add(g:r, T())
execute "normal! 1Go// x\<Esc>"
call add(g:r, T())
execute "normal! 6Go// x\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7GS// y\<Esc>"
call add(g:r, S())
execute "normal! 7Go// x\<Esc>"
call add(g:r, T())
execute "normal! 3GS// y\<Esc>"
call add(g:r, T())
execute "normal! 7Go// x\<Esc>"
call add(g:r, S())
execute "normal! 6GO// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 3Gx"
call add(g:r, T())
execute "normal! 1Gx"
call add(g:r, T())
:3,5d
call add(g:r, S())
:s/x/y/
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7GS\<Esc>"
call add(g:r, T())
:1d
call add(g:r, T())
:$d
call add(g:r, T())
execute "normal! 12Gddp"
call add(g:r, T())
execute "normal! 7Gp"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6Go## H\<CR>t\<Esc>"
call add(g:r, T())
execute "normal! 4Gddp"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6Go#include <q.h>\<Esc>"
call add(g:r, T())
:m0
call add(g:r, T())
:2,4m$
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 5GA {\<Esc>"
call add(g:r, T())
execute "normal! 12Gdap"
call add(g:r, S())
execute "normal! 3Gox\<C-c>"
call add(g:r, T())
execute "normal! 9Gx"
call add(g:r, S())
execute "normal! 10Gox\<C-c>"
call add(g:r, S())
:$d
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2Go## H\<CR>t\<Esc>"
call add(g:r, T())
execute "normal! 5G2J"
call add(g:r, T())
execute "normal! 7GOx\<Esc>"
call add(g:r, T())
execute "normal! 2Gix\<Esc>"
call add(g:r, T())
execute "normal! 2Gix\<Esc>"
call add(g:r, T())
:%d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11G3dd"
call add(g:r, T())
:m0
call add(g:r, T())
:%d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:1,2t$
call add(g:r, T())
execute "normal! 3GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4Gddp"
call add(g:r, T())
execute "normal! 2Go// x\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4GO// x\<Esc>"
call add(g:r, T())
:$d
call add(g:r, S())
execute "normal! 9GO// x\<Esc>"
call add(g:r, S())
:s/x/y/
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4Go## H\<CR>t\<Esc>"
call add(g:r, T())
execute "normal! 6GOx\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:m0
call add(g:r, S())
execute "normal! 3GO// x\<Esc>"
call add(g:r, T())
execute "normal! 6GO// x\<Esc>"
call add(g:r, T())
execute "normal! 1Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 9GS// y\<Esc>"
call add(g:r, S())
:1,2t$
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7Gdd"
call add(g:r, T())
execute "normal! 4G>>"
call add(g:r, T())
execute "normal! 3GOx\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:$d
call add(g:r, T())
execute "normal! 8GA {\<Esc>"
call add(g:r, S())
execute "normal! 2G2J"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2GO// x\<Esc>"
call add(g:r, T())
:3,5d
call add(g:r, T())
execute "normal! 8Go// x\<Esc>"
call add(g:r, T())
execute "normal! 7Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11GOx\<Esc>"
call add(g:r, T())
execute "normal! 5G>>"
call add(g:r, T())
execute "normal! 3Gddp"
call add(g:r, T())
:%d
call add(g:r, T())
execute "normal! 2Gddp"
call add(g:r, T())
execute "normal! 10Gdap"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:1d
call add(g:r, T())
execute "normal! 11GA {\<Esc>"
call add(g:r, T())
execute "normal! 3Gp"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 8Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 10GS// y\<Esc>"
call add(g:r, T())
execute "normal! 9Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10Go## H\<CR>t\<Esc>"
call add(g:r, T())
execute "normal! 2GOx\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4GO{\<Esc>"
call add(g:r, T())
execute "normal! 8Gyyp"
call add(g:r, S())
execute "normal! 12Gox\<C-c>"
call add(g:r, S())
execute "normal! 5Gdd"
call add(g:r, T())
execute "normal! 5GA {\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 1GS// y\<Esc>"
call add(g:r, T())
execute "normal! 10GS// y\<Esc>"
call add(g:r, T())
execute "normal! 3Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:1,2t$
call add(g:r, T())
execute "normal! 11GS\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11Go// x\<Esc>"
call add(g:r, T())
execute "normal! 5Gox\<C-c>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 1Go#include <q.h>\<Esc>"
call add(g:r, S())
:$d
call add(g:r, T())
execute "normal! 8GS// y\<Esc>"
call add(g:r, S())
execute "normal! 1Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 9GO// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9GJ"
call add(g:r, S())
:m0
call add(g:r, S())
execute "normal! 4G3dd"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2G3dd"
call add(g:r, S())
execute "normal! 12Gx"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 2GO// x\<Esc>"
call add(g:r, T())
:1,2t$
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 5GS// y\<Esc>"
call add(g:r, T())
execute "normal! 2GS// y\<Esc>"
call add(g:r, S())
:m0
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4GO// x\<Esc>"
call add(g:r, S())
execute "normal! 12Go// x\<Esc>"
call add(g:r, T())
execute "normal! 3GO// x\<Esc>"
call add(g:r, T())
execute "normal! 6GO// x\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:3,5d
call add(g:r, T())
:s/x/y/
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10GO{\<Esc>"
call add(g:r, T())
execute "normal! 2G3dd"
call add(g:r, T())
execute "normal! 12Gix\<Esc>"
call add(g:r, T())
execute "normal! 4GS\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6GJ"
call add(g:r, T())
execute "normal! 9Gox\<C-c>"
call add(g:r, T())
:1,2t$
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4GA {\<Esc>"
call add(g:r, T())
execute "normal! 3Go## H\<CR>t\<Esc>"
call add(g:r, T())
execute "normal! 3G3dd"
call add(g:r, T())
execute "normal! 10G>>"
call add(g:r, T())
:3,5d
call add(g:r, T())
execute "normal! 12GOx\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2GO// x\<Esc>"
call add(g:r, T())
:s/x/y/
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12GOx\<Esc>"
call add(g:r, S())
:1d
call add(g:r, S())
execute "normal! 3Go## H\<CR>t\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7Go// x\<Esc>"
call add(g:r, T())
:1d
call add(g:r, T())
execute "normal! 5Gix\<Esc>"
call add(g:r, S())
execute "normal! 6Gdd"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10Go// x\<Esc>"
call add(g:r, T())
:1d
call add(g:r, T())
execute "normal! 8GO// x\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 1GyyP"
call add(g:r, T())
:s/x/y/
call add(g:r, T())
execute "normal! 10Gdd"
call add(g:r, T())
execute "normal! 8G3dd"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 5Go}\<Esc>"
call add(g:r, T())
execute "normal! 6Go## H\<CR>t\<Esc>"
call add(g:r, S())
:3,5d
call add(g:r, S())
execute "normal! 9GJ"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9Gix\<Esc>"
call add(g:r, T())
:1d
call add(g:r, T())
execute "normal! 11G3dd"
call add(g:r, S())
execute "normal! 8GyyP"
call add(g:r, T())
execute "normal! 11Gdd"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10Gddp"
call add(g:r, T())
execute "normal! 5G2J"
call add(g:r, T())
execute "normal! 10Go// x\<Esc>"
call add(g:r, T())
execute "normal! 2Gyyp"
call add(g:r, T())
:$d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 12GO// x\<Esc>"
call add(g:r, S())
execute "normal! 10GS// y\<Esc>"
call add(g:r, S())
execute "normal! 11Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6Go// x\<Esc>"
call add(g:r, S())
execute "normal! 10GO// x\<Esc>"
call add(g:r, T())
:s/x/y/
call add(g:r, T())
execute "normal! 8Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 6Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 6GO// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11Gix\<Esc>"
call add(g:r, T())
:$d
call add(g:r, T())
execute "normal! 8GJ"
call add(g:r, S())
execute "normal! 7GO{\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6Go// x\<Esc>"
call add(g:r, T())
execute "normal! 2Go// x\<Esc>"
call add(g:r, S())
:3,5d
call add(g:r, T())
execute "normal! 8GS\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4GA {\<Esc>"
call add(g:r, T())
execute "normal! 5GS\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6GO// x\<Esc>"
call add(g:r, T())
execute "normal! 11GO// x\<Esc>"
call add(g:r, S())
execute "normal! 4GO// x\<Esc>"
call add(g:r, S())
execute "normal! 5GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7GS// y\<Esc>"
call add(g:r, T())
execute "normal! 4Go// x\<Esc>"
call add(g:r, T())
:3,5d
call add(g:r, S())
execute "normal! 12GS// y\<Esc>"
call add(g:r, S())
execute "normal! 3GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11GS// y\<Esc>"
call add(g:r, T())
:3,5d
call add(g:r, S())
:3,5d
call add(g:r, T())
execute "normal! 5GO// x\<Esc>"
call add(g:r, T())
:$d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7GS// y\<Esc>"
call add(g:r, T())
:2,4m$
call add(g:r, T())
execute "normal! 6Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 3Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9GO{\<Esc>"
call add(g:r, S())
:$d
call add(g:r, T())
:m0
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4Gdap"
call add(g:r, S())
:m0
call add(g:r, T())
execute "normal! 12G>>"
call add(g:r, T())
execute "normal! 10GJ"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 8GS// y\<Esc>"
call add(g:r, T())
execute "normal! 6GO// x\<Esc>"
call add(g:r, T())
execute "normal! 10GS// y\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7Gox\<C-c>"
call add(g:r, S())
execute "normal! 6G2J"
call add(g:r, S())
execute "normal! 6G3dd"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:$d
call add(g:r, T())
execute "normal! 7GS// y\<Esc>"
call add(g:r, T())
execute "normal! 11GS// y\<Esc>"
call add(g:r, S())
execute "normal! 5GS// y\<Esc>"
call add(g:r, T())
execute "normal! 5Go// x\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2GJ"
call add(g:r, T())
execute "normal! 5GS\<Esc>"
call add(g:r, T())
execute "normal! 10GJ"
call add(g:r, T())
execute "normal! 10Gox\<C-c>"
call add(g:r, T())
execute "normal! 9Go## H\<CR>t\<Esc>"
call add(g:r, T())
execute "normal! 8GS\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 12GO// x\<Esc>"
call add(g:r, T())
execute "normal! 12Go#include <q.h>\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2Go// x\<Esc>"
call add(g:r, T())
:$d
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12Gx"
call add(g:r, T())
execute "normal! 10Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2GA {\<Esc>"
call add(g:r, T())
execute "normal! 6GyyP"
call add(g:r, T())
execute "normal! 11GJ"
call add(g:r, T())
execute "normal! 2GyyP"
call add(g:r, S())
:1d
call add(g:r, S())
execute "normal! 11GJ"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4Gp"
call add(g:r, T())
execute "normal! 6GO{\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11G2J"
call add(g:r, T())
execute "normal! 1Gddp"
call add(g:r, T())
execute "normal! 2G>>"
call add(g:r, T())
execute "normal! 1Gix\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 3GS// y\<Esc>"
call add(g:r, S())
execute "normal! 10Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 11GO// x\<Esc>"
call add(g:r, T())
execute "normal! 9Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:2,4m$
call add(g:r, T())
execute "normal! 5GO{\<Esc>"
call add(g:r, S())
execute "normal! 7GA {\<Esc>"
call add(g:r, T())
execute "normal! 9GyyP"
call add(g:r, T())
execute "normal! 4GOx\<Esc>"
call add(g:r, T())
:m0
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10Gyyp"
call add(g:r, T())
:m0
call add(g:r, S())
execute "normal! 3GO{\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 9Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 9Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2GO// x\<Esc>"
call add(g:r, S())
execute "normal! 3Go#include <q.h>\<Esc>"
call add(g:r, T())
:m0
call add(g:r, S())
execute "normal! 10GS// y\<Esc>"
call add(g:r, S())
execute "normal! 1Go#include <q.h>\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10Go// x\<Esc>"
call add(g:r, T())
:s/x/y/
call add(g:r, T())
execute "normal! 3G3dd"
call add(g:r, T())
:%d
call add(g:r, T())
execute "normal! 7GJ"
call add(g:r, T())
execute "normal! 8GA {\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 8GO// x\<Esc>"
call add(g:r, S())
execute "normal! 3GO// x\<Esc>"
call add(g:r, T())
execute "normal! 5Go#include <q.h>\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 7GS// y\<Esc>"
call add(g:r, T())
execute "normal! 12GO// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12Gp"
call add(g:r, T())
:3,5d
call add(g:r, S())
execute "normal! 8GJ"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4Go// x\<Esc>"
call add(g:r, T())
execute "normal! 10GO// x\<Esc>"
call add(g:r, S())
execute "normal! 3Go// x\<Esc>"
call add(g:r, T())
execute "normal! 6GO// x\<Esc>"
call add(g:r, T())
execute "normal! 6Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 11GO// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 8GS// y\<Esc>"
call add(g:r, T())
execute "normal! 3Go// x\<Esc>"
call add(g:r, T())
execute "normal! 5GS// y\<Esc>"
call add(g:r, T())
execute "normal! 3GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 5GO// x\<Esc>"
call add(g:r, S())
execute "normal! 3Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 5Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 10Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 7GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 3GS// y\<Esc>"
call add(g:r, T())
execute "normal! 7Go#include <q.h>\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 7Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 9GO// x\<Esc>"
call add(g:r, S())
execute "normal! 10Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 8Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 9GO// x\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:3,5d
call add(g:r, T())
execute "normal! 3Go#include <q.h>\<Esc>"
call add(g:r, T())
:1,2t$
call add(g:r, S())
execute "normal! 7Go// x\<Esc>"
call add(g:r, T())
execute "normal! 11GO// x\<Esc>"
call add(g:r, T())
execute "normal! 10GS// y\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12Gx"
call add(g:r, S())
execute "normal! 12GyyP"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 1Go#include <q.h>\<Esc>"
call add(g:r, T())
:1,2t$
call add(g:r, S())
execute "normal! 3GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12Go// x\<Esc>"
call add(g:r, S())
execute "normal! 12GO// x\<Esc>"
call add(g:r, T())
execute "normal! 8GO// x\<Esc>"
call add(g:r, T())
:s/x/y/
call add(g:r, S())
execute "normal! 9Go#include <q.h>\<Esc>"
call add(g:r, T())
:2,4m$
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 1Go// x\<Esc>"
call add(g:r, T())
execute "normal! 8Go// x\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12Gddp"
call add(g:r, T())
execute "normal! 8Gdap"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 6GS// y\<Esc>"
call add(g:r, T())
execute "normal! 12Go// x\<Esc>"
call add(g:r, T())
execute "normal! 10GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6Go## H\<CR>t\<Esc>"
call add(g:r, S())
execute "normal! 3Gox\<C-c>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6Gox\<C-c>"
call add(g:r, T())
:m0
call add(g:r, S())
execute "normal! 12Go## H\<CR>t\<Esc>"
call add(g:r, T())
:%d
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:3,5d
call add(g:r, T())
:2,4m$
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 1GO// x\<Esc>"
call add(g:r, T())
:1,2t$
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10GOx\<Esc>"
call add(g:r, S())
execute "normal! 7Gdap"
call add(g:r, T())
execute "normal! 5Gdap"
call add(g:r, T())
execute "normal! 6Gddp"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 1Gyyp"
call add(g:r, S())
:%d
call add(g:r, T())
:m0
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 8Go// x\<Esc>"
call add(g:r, T())
:1,2t$
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12GO// x\<Esc>"
call add(g:r, S())
execute "normal! 2Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 4Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 7Go// x\<Esc>"
call add(g:r, T())
:1d
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 3G2J"
call add(g:r, T())
execute "normal! 2GO{\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9Gix\<Esc>"
call add(g:r, T())
execute "normal! 5Go}\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2GS// y\<Esc>"
call add(g:r, T())
:3,5d
call add(g:r, S())
execute "normal! 12GO// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2GO// x\<Esc>"
call add(g:r, T())
execute "normal! 5Go// x\<Esc>"
call add(g:r, T())
:1,2t$
call add(g:r, T())
:1,2t$
call add(g:r, S())
execute "normal! 4Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2G3dd"
call add(g:r, T())
execute "normal! 2Go// x\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4Gix\<Esc>"
call add(g:r, T())
execute "normal! 5Gox\<C-c>"
call add(g:r, T())
execute "normal! 12GyyP"
call add(g:r, S())
execute "normal! 11Gdap"
call add(g:r, S())
execute "normal! 12Gix\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:1d
call add(g:r, T())
execute "normal! 8Go## H\<CR>t\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6GyyP"
call add(g:r, S())
:s/x/y/
call add(g:r, S())
execute "normal! 9Gdap"
call add(g:r, S())
execute "normal! 1Gx"
call add(g:r, S())
:1d
call add(g:r, T())
execute "normal! 12G2J"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12GO// x\<Esc>"
call add(g:r, S())
execute "normal! 12Go#include <q.h>\<Esc>"
call add(g:r, T())
:%d
call add(g:r, T())
execute "normal! 5Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7GS\<Esc>"
call add(g:r, T())
execute "normal! 12Go## H\<CR>t\<Esc>"
call add(g:r, S())
:1,2t$
call add(g:r, T())
execute "normal! 6Go// x\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12Go}\<Esc>"
call add(g:r, S())
execute "normal! 10Go## H\<CR>t\<Esc>"
call add(g:r, T())
:%d
call add(g:r, T())
execute "normal! 2Gdd"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4GO// x\<Esc>"
call add(g:r, T())
execute "normal! 9GO// x\<Esc>"
call add(g:r, T())
execute "normal! 3GS// y\<Esc>"
call add(g:r, S())
execute "normal! 9Go#include <q.h>\<Esc>"
call add(g:r, S())
:%d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9Gp"
call add(g:r, S())
execute "normal! 4Gx"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4Go// x\<Esc>"
call add(g:r, S())
execute "normal! 9Gp"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:m0
call add(g:r, T())
execute "normal! 10Go// x\<Esc>"
call add(g:r, T())
execute "normal! 6Go// x\<Esc>"
call add(g:r, T())
execute "normal! 4Go#include <q.h>\<Esc>"
call add(g:r, T())
:1d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10Gx"
call add(g:r, S())
:m0
call add(g:r, T())
execute "normal! 6Go// x\<Esc>"
call add(g:r, T())
execute "normal! 4Go// x\<Esc>"
call add(g:r, S())
execute "normal! 12Gix\<Esc>"
call add(g:r, T())
execute "normal! 10Gp"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7GS// y\<Esc>"
call add(g:r, T())
execute "normal! 11Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 11Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 3GS// y\<Esc>"
call add(g:r, S())
execute "normal! 10Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 8GO// x\<Esc>"
call add(g:r, T())
execute "normal! 1Go// x\<Esc>"
call add(g:r, S())
:3,5d
call add(g:r, S())
execute "normal! 7Go// x\<Esc>"
call add(g:r, T())
execute "normal! 12GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 1GO{\<Esc>"
call add(g:r, T())
execute "normal! 1G>>"
call add(g:r, S())
:1d
call add(g:r, S())
:$d
call add(g:r, T())
execute "normal! 3G3dd"
call add(g:r, T())
execute "normal! 12GJ"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10GS\<Esc>"
call add(g:r, S())
execute "normal! 4GA {\<Esc>"
call add(g:r, T())
:1,2t$
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:m0
call add(g:r, T())
execute "normal! 1Gp"
call add(g:r, T())
:m0
call add(g:r, S())
execute "normal! 6GyyP"
call add(g:r, S())
execute "normal! 6Gddp"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 1GyyP"
call add(g:r, T())
execute "normal! 5Gp"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:%d
call add(g:r, T())
:2,4m$
call add(g:r, S())
:1,2t$
call add(g:r, T())
execute "normal! 4G3dd"
call add(g:r, T())
execute "normal! 10GJ"
call add(g:r, T())
execute "normal! 1Gox\<C-c>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 5Gddp"
call add(g:r, T())
execute "normal! 3Gox\<C-c>"
call add(g:r, T())
execute "normal! 5Gdd"
call add(g:r, T())
execute "normal! 5G2J"
call add(g:r, T())
execute "normal! 9Go}\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:2,4m$
call add(g:r, T())
execute "normal! 10G3dd"
call add(g:r, T())
execute "normal! 3GA {\<Esc>"
call add(g:r, S())
:1d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12GS// y\<Esc>"
call add(g:r, T())
execute "normal! 12Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 8G3dd"
call add(g:r, T())
:1d
call add(g:r, S())
execute "normal! 8Gdap"
call add(g:r, S())
execute "normal! 9GyyP"
call add(g:r, S())
execute "normal! 2Gox\<C-c>"
call add(g:r, T())
execute "normal! 9Gix\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12GS// y\<Esc>"
call add(g:r, T())
execute "normal! 3Go#include <q.h>\<Esc>"
call add(g:r, S())
:3,5d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6GS// y\<Esc>"
call add(g:r, S())
:1d
call add(g:r, T())
execute "normal! 2GO// x\<Esc>"
call add(g:r, T())
execute "normal! 8Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4Gp"
call add(g:r, S())
execute "normal! 6Gx"
call add(g:r, T())
execute "normal! 3Go// x\<Esc>"
call add(g:r, T())
execute "normal! 5Gyyp"
call add(g:r, S())
execute "normal! 1Gix\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10GOx\<Esc>"
call add(g:r, T())
execute "normal! 7Go}\<Esc>"
call add(g:r, T())
:$d
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:1d
call add(g:r, T())
execute "normal! 10GO// x\<Esc>"
call add(g:r, T())
execute "normal! 7GO// x\<Esc>"
call add(g:r, T())
execute "normal! 4GO// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 5Gddp"
call add(g:r, T())
:$d
call add(g:r, S())
execute "normal! 6Go## H\<CR>t\<Esc>"
call add(g:r, T())
execute "normal! 4Gx"
call add(g:r, T())
execute "normal! 1G2J"
call add(g:r, S())
execute "normal! 6GyyP"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 8GO// x\<Esc>"
call add(g:r, T())
:$d
call add(g:r, T())
execute "normal! 11GO// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10Gdap"
call add(g:r, S())
:%d
call add(g:r, S())
execute "normal! 1Gddp"
call add(g:r, S())
execute "normal! 2Gdd"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 1Gdd"
call add(g:r, S())
execute "normal! 5GA {\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12G>>"
call add(g:r, T())
execute "normal! 4GyyP"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:m0
call add(g:r, S())
execute "normal! 8Gdd"
call add(g:r, T())
:$d
call add(g:r, S())
:1d
call add(g:r, S())
:2,4m$
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:m0
call add(g:r, T())
execute "normal! 8G3dd"
call add(g:r, T())
execute "normal! 8Gdap"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4GJ"
call add(g:r, T())
execute "normal! 11GO{\<Esc>"
call add(g:r, T())
execute "normal! 7GOx\<Esc>"
call add(g:r, T())
execute "normal! 2GyyP"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9GO// x\<Esc>"
call add(g:r, T())
execute "normal! 2GS// y\<Esc>"
call add(g:r, S())
:$d
call add(g:r, S())
execute "normal! 11GO// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12GO// x\<Esc>"
call add(g:r, S())
execute "normal! 1GS// y\<Esc>"
call add(g:r, T())
execute "normal! 10Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 4GS// y\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4G3dd"
call add(g:r, T())
execute "normal! 6Gdd"
call add(g:r, S())
execute "normal! 2G2J"
call add(g:r, S())
execute "normal! 12Gyyp"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:1,2t$
call add(g:r, S())
:$d
call add(g:r, S())
execute "normal! 7Go}\<Esc>"
call add(g:r, S())
execute "normal! 1G3dd"
call add(g:r, T())
execute "normal! 11Gp"
call add(g:r, T())
:1d
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9Go// x\<Esc>"
call add(g:r, T())
execute "normal! 11GO// x\<Esc>"
call add(g:r, T())
execute "normal! 8GO// x\<Esc>"
call add(g:r, S())
execute "normal! 2Go// x\<Esc>"
call add(g:r, S())
:3,5d
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10G2J"
call add(g:r, T())
execute "normal! 3GS\<Esc>"
call add(g:r, T())
execute "normal! 11Gx"
call add(g:r, T())
:2,4m$
call add(g:r, S())
:%d
call add(g:r, T())
execute "normal! 10Go## H\<CR>t\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:2,4m$
call add(g:r, T())
:$d
call add(g:r, S())
execute "normal! 9G2J"
call add(g:r, S())
:3,5d
call add(g:r, T())
execute "normal! 5Gdd"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11GyyP"
call add(g:r, S())
:s/x/y/
call add(g:r, T())
:1d
call add(g:r, S())
execute "normal! 3GA {\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9G3dd"
call add(g:r, T())
execute "normal! 10Gox\<C-c>"
call add(g:r, T())
execute "normal! 2Gp"
call add(g:r, T())
execute "normal! 11GyyP"
call add(g:r, T())
execute "normal! 10Go// x\<Esc>"
call add(g:r, T())
:1,2t$
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4Go## H\<CR>t\<Esc>"
call add(g:r, S())
execute "normal! 11Gdd"
call add(g:r, T())
execute "normal! 9Go## H\<CR>t\<Esc>"
call add(g:r, T())
execute "normal! 12Gdap"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9Go// x\<Esc>"
call add(g:r, T())
execute "normal! 12GO// x\<Esc>"
call add(g:r, T())
execute "normal! 8Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7Go// x\<Esc>"
call add(g:r, T())
:s/x/y/
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:%d
call add(g:r, S())
execute "normal! 7Gp"
call add(g:r, T())
execute "normal! 6Go}\<Esc>"
call add(g:r, S())
execute "normal! 6GyyP"
call add(g:r, T())
:2,4m$
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 11Go// x\<Esc>"
call add(g:r, S())
execute "normal! 7GS// y\<Esc>"
call add(g:r, T())
execute "normal! 9Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 3GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7GJ"
call add(g:r, T())
execute "normal! 6GA {\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7GS// y\<Esc>"
call add(g:r, T())
execute "normal! 3GS// y\<Esc>"
call add(g:r, T())
:s/x/y/
call add(g:r, S())
execute "normal! 3GS// y\<Esc>"
call add(g:r, T())
execute "normal! 10GO// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 3Gddp"
call add(g:r, S())
:s/x/y/
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2Go// x\<Esc>"
call add(g:r, T())
execute "normal! 9Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 7GO// x\<Esc>"
call add(g:r, S())
execute "normal! 10Go// x\<Esc>"
call add(g:r, T())
execute "normal! 11Go// x\<Esc>"
call add(g:r, T())
:2,4m$
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 4Go// x\<Esc>"
call add(g:r, T())
execute "normal! 1GO// x\<Esc>"
call add(g:r, T())
execute "normal! 2Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6Go// x\<Esc>"
call add(g:r, T())
execute "normal! 7Gdap"
call add(g:r, T())
execute "normal! 3Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:3,5d
call add(g:r, T())
execute "normal! 2Go// x\<Esc>"
call add(g:r, S())
execute "normal! 5GS// y\<Esc>"
call add(g:r, T())
execute "normal! 4GO// x\<Esc>"
call add(g:r, T())
execute "normal! 9Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 8Go// x\<Esc>"
call add(g:r, S())
execute "normal! 2Go// x\<Esc>"
call add(g:r, S())
execute "normal! 3GS// y\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2Gox\<C-c>"
call add(g:r, T())
execute "normal! 6Go}\<Esc>"
call add(g:r, T())
:$d
call add(g:r, T())
:s/x/y/
call add(g:r, T())
execute "normal! 9GS\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11GOx\<Esc>"
call add(g:r, T())
execute "normal! 2Gddp"
call add(g:r, S())
execute "normal! 9Go}\<Esc>"
call add(g:r, T())
execute "normal! 6Gox\<C-c>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9GyyP"
call add(g:r, T())
:m0
call add(g:r, T())
execute "normal! 3Gddp"
call add(g:r, T())
execute "normal! 4Gp"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:%d
call add(g:r, T())
execute "normal! 10Gix\<Esc>"
call add(g:r, T())
execute "normal! 6G3dd"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 8GS\<Esc>"
call add(g:r, T())
execute "normal! 3Gdd"
call add(g:r, S())
:1d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2Gx"
call add(g:r, S())
execute "normal! 1Gix\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9GS\<Esc>"
call add(g:r, T())
execute "normal! 9G2J"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 3GyyP"
call add(g:r, T())
execute "normal! 5GS\<Esc>"
call add(g:r, S())
execute "normal! 4Gp"
call add(g:r, S())
execute "normal! 7Go}\<Esc>"
call add(g:r, T())
execute "normal! 12Gx"
call add(g:r, T())
execute "normal! 6Gx"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 12Gp"
call add(g:r, T())
execute "normal! 5Gx"
call add(g:r, T())
:%d
call add(g:r, S())
:2,4m$
call add(g:r, S())
execute "normal! 9GyyP"
call add(g:r, T())
execute "normal! 11GS\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 7Gddp"
call add(g:r, T())
execute "normal! 11Gox\<C-c>"
call add(g:r, T())
execute "normal! 6G3dd"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:m0
call add(g:r, T())
execute "normal! 5Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 10GO// x\<Esc>"
call add(g:r, T())
:s/x/y/
call add(g:r, T())
execute "normal! 11Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 9GS// y\<Esc>"
call add(g:r, T())
execute "normal! 9Go// x\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
:1d
call add(g:r, S())
execute "normal! 9Go// x\<Esc>"
call add(g:r, S())
execute "normal! 8Go#include <q.h>\<Esc>"
call add(g:r, S())
execute "normal! 8Go#include <q.h>\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 1Go## H\<CR>t\<Esc>"
call add(g:r, T())
:2,4m$
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 1G3dd"
call add(g:r, S())
execute "normal! 2GOx\<Esc>"
call add(g:r, T())
execute "normal! 8Go// x\<Esc>"
call add(g:r, S())
execute "normal! 12Gdd"
call add(g:r, T())
:1d
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 5Gdap"
call add(g:r, T())
execute "normal! 6G2J"
call add(g:r, T())
execute "normal! 3GS\<Esc>"
call add(g:r, S())
:1d
call add(g:r, S())
execute "normal! 4G3dd"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 11Go// x\<Esc>"
call add(g:r, T())
execute "normal! 8GO// x\<Esc>"
call add(g:r, S())
execute "normal! 6Go// x\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9GS// y\<Esc>"
call add(g:r, S())
execute "normal! 7Go#include <q.h>\<Esc>"
call add(g:r, T())
execute "normal! 2Go// x\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 9GO// x\<Esc>"
call add(g:r, S())
execute "normal! 7GO// x\<Esc>"
call add(g:r, T())
execute "normal! 1Go#include <q.h>\<Esc>"
call add(g:r, T())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
function! T() abort
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 6GS// y\<Esc>"
call add(g:r, S())
:2,4m$
call add(g:r, T())
echo join(g:r, "\n")
