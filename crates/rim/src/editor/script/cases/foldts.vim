set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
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
let g:r = [S()]
normal! zM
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
let g:r = [S()]
normal! 2Gzc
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
let g:r = [S()]
normal! 3GdD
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
let g:r = [S()]
normal! 3Gdd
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
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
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
let g:r = [S()]
execute "normal! 2GO}\<Esc>"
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
let g:r = [S()]
normal! 1GddP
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
let g:r = [S()]
normal! 5GJ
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
let g:r = [S()]
execute "normal! Go{\<Esc>"
call add(g:r, S())
execute "normal! o}\<Esc>"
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
let g:r = [S()]
normal! 7Gdd
call add(g:r, S())
normal! 7Gdd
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
let g:r = [S()]
normal! 2Gyy
call add(g:r, S())
normal! 3Gp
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
let g:r = [S()]
%d
call add(g:r, S())
call setline(1, ["a","b"])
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
let g:r = [S()]
execute "normal! 10Go// z\<Esc>"
call add(g:r, S())
normal! 12Gdd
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
let g:r = [S()]
normal! zRzMzv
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
let g:r = [S()]
normal! 2GzcGzo
call add(g:r, S())
normal! gg3zc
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
let g:r = [S()]
1,3d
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
let g:r = [S()]
normal! 16Gdd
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
let g:r = [S()]
normal! 6Gdd
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! zM
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 2Gzc
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3GdD
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2GO}\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 1GddP
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 5GJ
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! Go{\<Esc>"
call add(g:r, S())
execute "normal! o}\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 7Gdd
call add(g:r, S())
normal! 7Gdd
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 2Gyy
call add(g:r, S())
normal! 3Gp
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! zM
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 2Gzc
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3GdD
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2GO}\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 1GddP
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 5GJ
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! Go{\<Esc>"
call add(g:r, S())
execute "normal! o}\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 7Gdd
call add(g:r, S())
normal! 7Gdd
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 2Gyy
call add(g:r, S())
normal! 3Gp
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
%d
call add(g:r, S())
call setline(1, ["a","b"])
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 10Go// z\<Esc>"
call add(g:r, S())
normal! 12Gdd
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
let g:r = [S()]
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
let g:r = [S()]
normal! zM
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
let g:r = [S()]
normal! 2Gzc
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
let g:r = [S()]
normal! 3GdD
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
let g:r = [S()]
normal! 3Gdd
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
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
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
let g:r = [S()]
execute "normal! 2GO}\<Esc>"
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
let g:r = [S()]
normal! 1GddP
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
let g:r = [S()]
normal! 5GJ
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
let g:r = [S()]
execute "normal! Go{\<Esc>"
call add(g:r, S())
execute "normal! o}\<Esc>"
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
let g:r = [S()]
normal! 7Gdd
call add(g:r, S())
normal! 7Gdd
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
let g:r = [S()]
normal! 2Gyy
call add(g:r, S())
normal! 3Gp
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
let g:r = [S()]
%d
call add(g:r, S())
call setline(1, ["a","b"])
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
let g:r = [S()]
execute "normal! 10Go// z\<Esc>"
call add(g:r, S())
normal! 12Gdd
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
let g:r = [S()]
normal! zRzMzv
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
let g:r = [S()]
normal! 2GzcGzo
call add(g:r, S())
normal! gg3zc
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! zM
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 2Gzc
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3GdD
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! 2GO}\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 1GddP
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 5GJ
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
execute "normal! Go{\<Esc>"
call add(g:r, S())
execute "normal! o}\<Esc>"
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 7Gdd
call add(g:r, S())
normal! 7Gdd
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 2Gyy
call add(g:r, S())
normal! 3Gp
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldminlines=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldminlines=2
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax foldminlines=2
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldminlines=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax foldminlines=2
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldminlines=3
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldminlines=3
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax foldminlines=3
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldminlines=3
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax foldminlines=3
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldnestmax=1
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldnestmax=1
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax foldnestmax=1
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldnestmax=1
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax foldnestmax=1
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldnestmax=2
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldnestmax=2
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax foldnestmax=2
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldnestmax=2
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax foldnestmax=2
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldnestmax=0
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldnestmax=0
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax foldnestmax=0
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldnestmax=0
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax foldnestmax=0
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=0
call setline(1, ["int f() {","  if (x) {","    y();","  }","}","","// a","// b","// c","int g(int a) {","  for (;;) {","    z();","  }","  while (1) { w(); }","}","#include <a.h>","#include <b.h>","#include <c.h>"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=0
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax foldlevel=0
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=markdown fdm=syntax foldlevel=0
call setline(1, ["# Title","","text","","## Sub","","- a","  - b","  - c","- d","","```c","int f() {","  return 1;","}","```","","    indented","    code","","## Next","","end"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax foldlevel=0
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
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
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=c fdm=syntax foldlevel=1
call setline(1, ["struct s {","  int a;","  int b;","};","enum e {","  A,","  B,","};","int h() {","  {","    int q;","  }","  switch (x) {","  case 1:","    a();","    break;","  default:","    b();","  }","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=lua fdm=syntax foldlevel=1
call setline(1, ["local function f(a,","  b)","  if a then","    return {","      1,","      2,","    }","  end","end","","for i = 1, 2 do","  print(i)","end","local t = {","  x = function()","    return 1","  end,","}"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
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
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
set ft=vim fdm=syntax foldlevel=1
call setline(1, ["function! F()","  if a","    echo 1","  else","    echo 2","  endif","endfunction","","if b","  echo 3","endif"])
function! S() abort
  sleep 40m
  let l = range(1, line('$'))
  return join(map(copy(l), 'foldlevel(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosed(v:val)'), ',') . ' | ' . join(map(copy(l), 'foldclosedend(v:val)'), ',')
endfunction
let g:r = [S()]
normal! 3Gdd
call add(g:r, S())
normal! u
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
execute "normal! 2Go// x\<Esc>"
call add(g:r, T())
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
execute "normal! 2Gox\<C-c>"
call add(g:r, S())
execute "normal! 5Gox\<Esc>"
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
execute "normal! 2GOx\<Esc>"
call add(g:r, T())
execute "normal! 12Gdd"
call add(g:r, T())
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
execute "normal! 2GJ"
call add(g:r, T())
call add(g:r, S())
normal! u
call add(g:r, T())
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
2,4m$
call add(g:r, T())
call add(g:r, S())
normal! u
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
execute "normal! 3Gyyjp"
call add(g:r, T())
call add(g:r, S())
execute "normal! \<C-r>"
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
execute "normal! 2Gx"
call add(g:r, S())
execute "normal! 2Gddu"
call add(g:r, T())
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
execute "normal! 5Gdd"
call add(g:r, T())
call add(g:r, S())
execute "normal! Go## More\<CR>x\<Esc>"
call add(g:r, T())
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
execute "normal! 10GA text\<Esc>"
call add(g:r, S())
execute "normal! 7Gdd"
call add(g:r, T())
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
%d
call add(g:r, T())
call setline(1, ["int a() {", "  b();", "}"])
call add(g:r, T())
call add(g:r, S())
echo join(g:r, "\n")
