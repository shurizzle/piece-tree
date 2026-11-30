for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
last
echo arglistid(9)
call S()
enew
argadd d.y
wincmd w
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd d.y
argglobal
args a.x b.x
$argument
argedit c.x
call S()
arglocal c.x d.y
call S()
new
call S()
args a.x b.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
close
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd w
wincmd p
close
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit c.x
argedit b.x
vsplit
first
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo execute('args')
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal c.x d.y
next
previous
call S()
arglocal!
arglocal
args *.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
2argument
call S()
$argument
args
new
call S()
wincmd j
wincmd p
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
enew
last
argadd
argglobal
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete *
call S()
arglocal *.x
call S()
argdelete b.x c.x
vsplit
echo argc(9) argc(-1) argc(0)
call S()
previous
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
vsplit
next
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal
call S()
echo execute('args')
2argument
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd
$argument
call S()
args d.y
first
split
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal
call S()
argedit b.x
call S()
$argument
enew
wincmd w
enew
previous
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal!
vsplit
call S()
echo argc(9) argc(-1) argc(0)
argadd sp\ ace.x
wincmd j
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete b.x c.x
argdelete b.x c.x
last
args d.y
argedit b.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd sp\ ace.x
argdelete *
first
args
arglocal!
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
previous
enew
argdelete b.x c.x
last
last
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
last
wincmd j
new
first
echo arglistid(9)
wincmd p
arglocal!
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
$argument
call S()
args
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
next
argdelete a.x
args *.x
call S()
args
wincmd j
call S()
wincmd j
args d.y
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd w
call S()
split
call S()
wincmd j
echo argv(0, 9) argv(1, -1) argv(0, 0)
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
last
arglocal c.x d.y
argadd d.y
argedit b.x
call S()
2argument
$argument
echo argv(0, 9) argv(1, -1) argv(0, 0)
args d.y
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal
argdelete b.x c.x
args
last
$argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit b.x
wincmd w
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
wincmd p
echo execute('args')
call S()
args a.x b.x
previous
echo argc(9) argc(-1) argc(0)
call S()
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
only
arglocal!
argedit c.x
wincmd w
argadd
next
$argument
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd sp\ ace.x
vsplit
argglobal a.x
new
call S()
args d.y
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args a.x b.x
echo argv(0, 9) argv(1, -1) argv(0, 0)
arglocal!
argadd d.y
vsplit
argdelete *
echo execute('args')
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo execute('args')
argglobal a.x
call S()
split
echo argc(9) argc(-1) argc(0)
argdelete *
args *.x
argedit b.x
args
call S()
args a.x b.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal
echo argc(9) argc(-1) argc(0)
call S()
wincmd c
wincmd c
arglocal!
argedit c.x
wincmd p
enew
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
next
wincmd c
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
next
call S()
arglocal!
argadd sp\ ace.x
echo argc(9) argc(-1) argc(0)
call S()
args
arglocal
call S()
only
arglocal *.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
first
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
2argument
arglocal
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
only
argglobal a.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete *
new
call S()
wincmd j
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal c.x d.y
args d.y
argedit c.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal
argglobal a.x
split
call S()
arglocal *.x
echo execute('args')
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit b.x
split
vsplit
argdelete b.x c.x
echo argv(0, 9) argv(1, -1) argv(0, 0)
only
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd d.y
argdelete *
split
argedit b.x
argedit c.x
call S()
args *.x
arglocal *.x
args d.y
call S()
argglobal a.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd d.y
enew
previous
call S()
echo arglistid(9)
call S()
argedit c.x
call S()
vsplit
wincmd c
only
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd sp\ ace.x
split
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
last
argdelete *
last
argedit c.x
call S()
last
wincmd c
argedit b.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd j
argglobal
call S()
wincmd j
call S()
args d.y
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
last
call S()
arglocal!
wincmd c
enew
call S()
vsplit
arglocal c.x d.y
argedit c.x
arglocal!
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal a.x
wincmd w
argadd d.y
call S()
args d.y
argedit b.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args *.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
vsplit
call S()
previous
argadd d.y
wincmd w
call S()
args *.x
arglocal *.x
argedit b.x
wincmd j
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal c.x d.y
enew
call S()
argadd d.y
call S()
close
echo execute('args')
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args a.x b.x
new
$argument
call S()
args d.y
echo arglistid(9)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal c.x d.y
call S()
argadd sp\ ace.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal
arglocal
arglocal
call S()
$argument
arglocal
wincmd p
call S()
argdelete b.x c.x
wincmd p
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
previous
arglocal *.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo execute('args')
call S()
close
new
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd c
argedit c.x
split
next
only
split
arglocal *.x
argadd
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
split
call S()
arglocal *.x
arglocal *.x
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
argdelete a.x
call S()
argadd d.y
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete *
argglobal
call S()
previous
echo argv(0, 9) argv(1, -1) argv(0, 0)
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
split
new
call S()
args *.x
wincmd c
argedit c.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal c.x d.y
split
previous
arglocal c.x d.y
echo argv(0, 9) argv(1, -1) argv(0, 0)
call S()
argglobal a.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
last
argadd
args *.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
split
first
wincmd w
wincmd w
argglobal
echo execute('args')
call S()
vsplit
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd c
call S()
previous
only
wincmd c
call S()
arglocal
wincmd w
argadd sp\ ace.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
split
$argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args a.x b.x
call S()
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
call S()
last
close
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
next
last
argadd d.y
argadd d.y
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd sp\ ace.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
vsplit
argadd sp\ ace.x
argglobal
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete *
wincmd p
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal!
echo argc(9) argc(-1) argc(0)
wincmd p
args a.x b.x
call S()
echo execute('args')
wincmd j
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
previous
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete b.x c.x
arglocal!
2argument
args
echo argv(0, 9) argv(1, -1) argv(0, 0)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
vsplit
argedit b.x
args *.x
echo arglistid(9)
call S()
argdelete *
call S()
arglocal *.x
args
$argument
args a.x b.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal c.x d.y
call S()
arglocal *.x
next
echo execute('args')
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal!
argglobal a.x
call S()
echo argc(9) argc(-1) argc(0)
args a.x b.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd j
echo arglistid(9)
previous
argglobal
echo argv(0, 9) argv(1, -1) argv(0, 0)
argedit b.x
call S()
argglobal
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete a.x
arglocal c.x d.y
wincmd w
call S()
$argument
only
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
$argument
wincmd c
echo execute('args')
next
arglocal *.x
first
call S()
args *.x
call S()
argdelete *
echo execute('args')
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd p
argglobal
first
arglocal
split
arglocal c.x d.y
enew
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal!
args a.x b.x
call S()
wincmd w
call S()
first
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
previous
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo argv(0, 9) argv(1, -1) argv(0, 0)
argglobal
arglocal c.x d.y
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit b.x
call S()
arglocal *.x
call S()
echo argc(9) argc(-1) argc(0)
args a.x b.x
call S()
echo execute('args')
split
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit c.x
arglocal c.x d.y
argdelete *
call S()
arglocal!
wincmd p
argedit c.x
call S()
argadd sp\ ace.x
arglocal *.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
$argument
arglocal c.x d.y
arglocal
call S()
argadd d.y
arglocal c.x d.y
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo argv(0, 9) argv(1, -1) argv(0, 0)
wincmd j
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd d.y
call S()
last
call S()
arglocal *.x
call S()
vsplit
args *.x
call S()
echo argv(0, 9) argv(1, -1) argv(0, 0)
argedit c.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal
wincmd p
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args a.x b.x
arglocal *.x
echo execute('args')
arglocal!
arglocal
call S()
argdelete b.x c.x
args
args
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
$argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd c
argedit c.x
call S()
wincmd w
vsplit
wincmd p
arglocal c.x d.y
close
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete a.x
call S()
argedit b.x
argglobal a.x
enew
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args d.y
vsplit
call S()
args *.x
argadd sp\ ace.x
echo execute('args')
enew
call S()
argedit b.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args a.x b.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal *.x
argedit b.x
close
call S()
echo arglistid(9)
echo argv(0, 9) argv(1, -1) argv(0, 0)
call S()
argglobal a.x
call S()
2argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal!
new
argadd d.y
split
echo argc(9) argc(-1) argc(0)
call S()
argedit c.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal
call S()
close
argdelete b.x c.x
argadd d.y
arglocal
argadd d.y
call S()
argedit c.x
args *.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
new
call S()
argglobal a.x
argedit b.x
argdelete a.x
echo execute('args')
argedit c.x
wincmd w
arglocal c.x d.y
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
close
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal
next
argedit b.x
split
arglocal c.x d.y
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal *.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit b.x
argadd
arglocal!
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd
args *.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd w
argadd d.y
args
new
wincmd j
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
call S()
last
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
enew
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args d.y
call S()
$argument
call S()
echo arglistid(9)
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
call S()
argglobal a.x
args
call S()
arglocal c.x d.y
next
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal c.x d.y
argdelete a.x
call S()
next
next
previous
argadd sp\ ace.x
vsplit
argadd
close
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
last
wincmd c
echo arglistid(9)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd p
call S()
argadd sp\ ace.x
call S()
argdelete b.x c.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args *.x
call S()
argdelete a.x
argdelete b.x c.x
close
wincmd w
argadd
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal
call S()
wincmd c
echo arglistid(9)
arglocal *.x
argglobal a.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
first
call S()
argdelete *
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal
echo argc(9) argc(-1) argc(0)
first
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal
first
next
call S()
first
$argument
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal c.x d.y
call S()
argglobal
argdelete b.x c.x
enew
only
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete *
argdelete b.x c.x
argedit b.x
enew
wincmd w
argglobal a.x
argglobal
call S()
echo argc(9) argc(-1) argc(0)
argglobal a.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
enew
wincmd c
call S()
argdelete b.x c.x
split
wincmd j
previous
echo arglistid(9)
call S()
next
call S()
enew
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
argadd
argadd
2argument
echo execute('args')
call S()
echo execute('args')
call S()
argglobal
only
call S()
wincmd w
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd
wincmd w
arglocal!
call S()
args
last
echo argc(9) argc(-1) argc(0)
argglobal a.x
call S()
args *.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd sp\ ace.x
echo arglistid(9)
argdelete *
arglocal
split
argdelete *
split
wincmd p
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args a.x b.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
next
$argument
$argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
first
echo arglistid(9)
args a.x b.x
call S()
argadd sp\ ace.x
echo argc(9) argc(-1) argc(0)
enew
args d.y
call S()
args a.x b.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd p
call S()
wincmd w
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
2argument
argedit c.x
only
args a.x b.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args
call S()
argdelete b.x c.x
args
argglobal
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
new
arglocal
echo arglistid(9)
vsplit
enew
call S()
wincmd p
call S()
enew
arglocal!
echo arglistid(9)
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo execute('args')
close
call S()
new
wincmd p
first
call S()
echo argc(9) argc(-1) argc(0)
arglocal *.x
call S()
2argument
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal
argedit c.x
argglobal a.x
wincmd p
call S()
2argument
vsplit
args *.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd p
argdelete a.x
only
$argument
echo argv(0, 9) argv(1, -1) argv(0, 0)
new
wincmd p
argadd
args d.y
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd w
argglobal
wincmd c
vsplit
wincmd j
call S()
vsplit
argglobal
echo argv(0, 9) argv(1, -1) argv(0, 0)
previous
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd sp\ ace.x
call S()
args a.x b.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal!
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
first
echo argc(9) argc(-1) argc(0)
2argument
new
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
only
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete b.x c.x
call S()
echo argc(9) argc(-1) argc(0)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo execute('args')
arglocal *.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd j
args d.y
argglobal a.x
arglocal *.x
arglocal *.x
call S()
argdelete b.x c.x
close
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd c
new
echo arglistid(9)
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal *.x
arglocal c.x d.y
argdelete *
wincmd w
wincmd c
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
close
argglobal
argglobal
argadd sp\ ace.x
new
arglocal
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
next
argdelete b.x c.x
argdelete b.x c.x
argdelete b.x c.x
new
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
2argument
argglobal a.x
call S()
new
args d.y
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
$argument
args
call S()
args a.x b.x
next
call S()
argglobal
arglocal
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete *
argdelete *
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args d.y
argdelete *
call S()
first
argdelete b.x c.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
enew
args d.y
call S()
arglocal!
arglocal *.x
call S()
argdelete a.x
first
argglobal a.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd
call S()
echo argc(9) argc(-1) argc(0)
argdelete a.x
call S()
$argument
call S()
2argument
wincmd p
wincmd c
echo arglistid(9)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit c.x
call S()
wincmd p
argadd d.y
args
args *.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
next
call S()
first
wincmd w
args a.x b.x
call S()
argadd sp\ ace.x
call S()
arglocal!
args d.y
first
only
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args d.y
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal
next
call S()
arglocal c.x d.y
args
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
first
wincmd w
next
call S()
wincmd j
call S()
argadd sp\ ace.x
next
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal
echo argv(0, 9) argv(1, -1) argv(0, 0)
call S()
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
call S()
argadd sp\ ace.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args a.x b.x
argglobal a.x
argadd d.y
argadd d.y
argadd sp\ ace.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
2argument
argdelete a.x
args
vsplit
args
only
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
only
call S()
argedit c.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete *
split
call S()
wincmd w
call S()
args
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
only
next
arglocal *.x
args
echo argc(9) argc(-1) argc(0)
last
echo arglistid(9)
args a.x b.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd w
next
arglocal!
echo execute('args')
split
call S()
echo argv(0, 9) argv(1, -1) argv(0, 0)
wincmd p
args *.x
wincmd j
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd p
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete a.x
argdelete a.x
call S()
last
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd d.y
call S()
only
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
new
arglocal c.x d.y
argadd sp\ ace.x
2argument
arglocal!
arglocal
2argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd p
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
first
wincmd j
wincmd w
only
arglocal
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
$argument
echo arglistid(9)
wincmd j
enew
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
new
argadd d.y
previous
only
arglocal *.x
call S()
new
echo argc(9) argc(-1) argc(0)
args a.x b.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args a.x b.x
split
args d.y
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd c
wincmd j
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
first
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo argc(9) argc(-1) argc(0)
echo arglistid(9)
first
wincmd w
argadd sp\ ace.x
echo argv(0, 9) argv(1, -1) argv(0, 0)
args
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args d.y
call S()
echo argv(0, 9) argv(1, -1) argv(0, 0)
argdelete a.x
only
argadd d.y
arglocal c.x d.y
arglocal!
call S()
$argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd c
call S()
argglobal a.x
argadd d.y
argadd d.y
last
argdelete *
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal!
echo argc(9) argc(-1) argc(0)
argdelete a.x
call S()
argglobal
call S()
next
echo argc(9) argc(-1) argc(0)
only
wincmd j
call S()
wincmd c
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd
echo arglistid(9)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal
call S()
next
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
vsplit
echo argv(0, 9) argv(1, -1) argv(0, 0)
argdelete a.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo arglistid(9)
call S()
arglocal!
arglocal!
call S()
echo arglistid(9)
argadd d.y
argglobal a.x
call S()
argadd d.y
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit c.x
arglocal!
argedit b.x
call S()
args *.x
call S()
2argument
enew
only
argadd sp\ ace.x
only
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd
call S()
arglocal *.x
args
wincmd c
call S()
enew
wincmd j
call S()
wincmd c
args
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd d.y
echo arglistid(9)
only
argadd sp\ ace.x
split
wincmd w
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal a.x
next
call S()
enew
argedit b.x
argadd d.y
call S()
argdelete a.x
argedit b.x
echo arglistid(9)
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit b.x
wincmd w
argedit c.x
argedit b.x
$argument
only
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
first
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd p
wincmd c
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal a.x
wincmd p
2argument
call S()
args d.y
previous
last
call S()
first
next
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
only
args d.y
previous
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
last
arglocal *.x
echo execute('args')
argadd sp\ ace.x
wincmd w
2argument
argdelete a.x
args
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal
wincmd w
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
argadd
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo argv(0, 9) argv(1, -1) argv(0, 0)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal a.x
only
wincmd j
previous
close
wincmd w
call S()
arglocal!
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
enew
argadd
args d.y
2argument
echo argv(0, 9) argv(1, -1) argv(0, 0)
argadd d.y
arglocal c.x d.y
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args
call S()
$argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit b.x
argadd sp\ ace.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal!
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
echo arglistid(9)
echo argv(0, 9) argv(1, -1) argv(0, 0)
call S()
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
argadd sp\ ace.x
call S()
arglocal c.x d.y
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo execute('args')
arglocal
split
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
close
new
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args a.x b.x
call S()
echo arglistid(9)
args
only
wincmd c
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
next
call S()
split
echo execute('args')
echo execute('args')
args *.x
$argument
split
argedit c.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd w
args
arglocal!
only
last
wincmd c
call S()
args *.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd p
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
new
first
$argument
first
arglocal c.x d.y
call S()
arglocal c.x d.y
call S()
argdelete b.x c.x
call S()
wincmd p
argadd sp\ ace.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit c.x
call S()
argedit b.x
call S()
wincmd p
call S()
next
$argument
args
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
split
vsplit
call S()
new
arglocal
argedit b.x
argadd sp\ ace.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
new
previous
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args d.y
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
call S()
args *.x
argglobal
arglocal!
args a.x b.x
argadd d.y
args *.x
argedit c.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal a.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
previous
argedit b.x
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
close
call S()
wincmd p
wincmd j
argglobal a.x
argedit c.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete a.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
close
call S()
args *.x
wincmd c
vsplit
call S()
argadd
call S()
echo argc(9) argc(-1) argc(0)
call S()
previous
wincmd p
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit b.x
call S()
wincmd c
argadd sp\ ace.x
call S()
first
call S()
echo arglistid(9)
argadd
argglobal a.x
arglocal c.x d.y
call S()
split
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete a.x
call S()
new
only
arglocal!
only
echo argc(9) argc(-1) argc(0)
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd p
wincmd c
args d.y
$argument
call S()
argglobal a.x
args a.x b.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete b.x c.x
echo execute('args')
call S()
first
enew
argedit c.x
echo argv(0, 9) argv(1, -1) argv(0, 0)
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args
close
argadd
args d.y
argedit b.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo argv(0, 9) argv(1, -1) argv(0, 0)
wincmd p
call S()
argadd
argadd
call S()
arglocal *.x
call S()
wincmd w
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
split
echo argv(0, 9) argv(1, -1) argv(0, 0)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args
argdelete a.x
argglobal a.x
2argument
new
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
split
call S()
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete b.x c.x
call S()
argedit c.x
call S()
last
argedit c.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
last
call S()
first
call S()
2argument
echo execute('args')
argglobal a.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete *
call S()
echo argc(9) argc(-1) argc(0)
argdelete b.x c.x
call S()
new
arglocal c.x d.y
first
call S()
new
next
call S()
argglobal
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit b.x
vsplit
argadd
call S()
argadd d.y
call S()
vsplit
wincmd j
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
new
wincmd j
echo arglistid(9)
call S()
vsplit
call S()
argedit b.x
args a.x b.x
close
2argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
split
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
vsplit
enew
wincmd w
call S()
close
new
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd sp\ ace.x
args
call S()
argdelete a.x
vsplit
call S()
arglocal *.x
wincmd c
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
only
arglocal!
argadd sp\ ace.x
call S()
enew
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal!
call S()
split
call S()
argdelete a.x
echo execute('args')
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
new
argedit c.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo argv(0, 9) argv(1, -1) argv(0, 0)
echo execute('args')
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd d.y
wincmd c
wincmd j
previous
only
wincmd p
arglocal c.x d.y
previous
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo argc(9) argc(-1) argc(0)
vsplit
last
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
arglocal
argedit c.x
next
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
first
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
first
argadd d.y
2argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
argadd sp\ ace.x
echo arglistid(9)
call S()
2argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo execute('args')
wincmd c
args d.y
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args
wincmd c
call S()
args *.x
first
echo arglistid(9)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd w
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
new
call S()
args *.x
call S()
argglobal
call S()
args d.y
wincmd c
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete b.x c.x
2argument
args d.y
argdelete a.x
argglobal
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete b.x c.x
args *.x
vsplit
arglocal *.x
call S()
split
echo argv(0, 9) argv(1, -1) argv(0, 0)
argedit c.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal
wincmd j
call S()
split
last
call S()
wincmd p
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd d.y
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete b.x c.x
split
call S()
args
vsplit
next
only
echo argc(9) argc(-1) argc(0)
echo arglistid(9)
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo execute('args')
argadd sp\ ace.x
arglocal
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd sp\ ace.x
arglocal
arglocal *.x
wincmd p
call S()
argdelete a.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
only
call S()
first
2argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd j
call S()
wincmd w
last
2argument
call S()
argadd d.y
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
enew
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal c.x d.y
vsplit
echo argv(0, 9) argv(1, -1) argv(0, 0)
call S()
split
wincmd c
call S()
wincmd c
enew
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo execute('args')
argdelete a.x
next
args
call S()
echo argc(9) argc(-1) argc(0)
echo argv(0, 9) argv(1, -1) argv(0, 0)
argdelete *
arglocal *.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
last
argdelete *
call S()
args d.y
argadd d.y
first
args *.x
call S()
arglocal
argadd
argglobal a.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
first
call S()
echo argc(9) argc(-1) argc(0)
args *.x
wincmd j
last
previous
echo argv(0, 9) argv(1, -1) argv(0, 0)
call S()
last
call S()
wincmd c
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete b.x c.x
previous
$argument
argadd
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete b.x c.x
argdelete a.x
argedit c.x
call S()
args d.y
args
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
enew
argdelete b.x c.x
args
echo argc(9) argc(-1) argc(0)
wincmd c
argdelete *
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd sp\ ace.x
argedit b.x
call S()
split
2argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd p
call S()
split
wincmd p
split
2argument
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit b.x
args d.y
args *.x
echo argv(0, 9) argv(1, -1) argv(0, 0)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
$argument
args d.y
args *.x
call S()
arglocal!
call S()
argedit b.x
first
only
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal!
call S()
wincmd p
arglocal!
arglocal
echo arglistid(9)
enew
last
argglobal a.x
call S()
args d.y
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
2argument
first
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args
wincmd j
call S()
argedit c.x
echo argc(9) argc(-1) argc(0)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd j
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
call S()
arglocal c.x d.y
wincmd c
arglocal
2argument
call S()
argadd sp\ ace.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd c
argadd
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
arglocal!
arglocal c.x d.y
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo execute('args')
vsplit
args *.x
arglocal *.x
args *.x
argglobal
argadd
argadd
new
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal
echo argv(0, 9) argv(1, -1) argv(0, 0)
argdelete *
enew
args *.x
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
argedit b.x
call S()
argdelete a.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
2argument
echo argc(9) argc(-1) argc(0)
wincmd j
enew
args d.y
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal *.x
arglocal c.x d.y
args d.y
arglocal
argedit b.x
argdelete b.x c.x
arglocal *.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit b.x
argglobal
$argument
call S()
first
args d.y
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal a.x
argedit b.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
split
wincmd w
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
only
arglocal
call S()
enew
arglocal c.x d.y
echo argv(0, 9) argv(1, -1) argv(0, 0)
call S()
echo execute('args')
args d.y
vsplit
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd w
argdelete *
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd sp\ ace.x
wincmd j
wincmd c
echo argc(9) argc(-1) argc(0)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo arglistid(9)
wincmd p
call S()
args d.y
call S()
wincmd p
echo arglistid(9)
call S()
next
call S()
echo execute('args')
call S()
argglobal a.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
next
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
2argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
$argument
first
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal
$argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal
argdelete *
wincmd w
argdelete b.x c.x
only
argdelete a.x
call S()
enew
last
previous
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
close
argadd d.y
wincmd p
wincmd w
argadd
args a.x b.x
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
arglocal!
argedit b.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
previous
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
argdelete *
argglobal a.x
args d.y
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
enew
args
call S()
argadd sp\ ace.x
call S()
wincmd j
argadd d.y
only
argdelete b.x c.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete *
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
vsplit
call S()
vsplit
call S()
previous
call S()
last
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
call S()
argdelete *
args d.y
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd j
enew
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal
first
wincmd j
first
call S()
argadd sp\ ace.x
call S()
echo argv(0, 9) argv(1, -1) argv(0, 0)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal!
args
args
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit c.x
wincmd j
only
call S()
close
arglocal!
arglocal
args d.y
args
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal *.x
arglocal c.x d.y
call S()
previous
argdelete *
call S()
new
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
new
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
close
argglobal a.x
echo arglistid(9)
echo argv(0, 9) argv(1, -1) argv(0, 0)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete b.x c.x
call S()
next
split
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
first
call S()
argdelete b.x c.x
next
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
first
argdelete b.x c.x
close
previous
echo arglistid(9)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
2argument
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
args a.x b.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal a.x
wincmd j
args a.x b.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal *.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
first
argedit c.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal *.x
echo argc(9) argc(-1) argc(0)
echo argc(9) argc(-1) argc(0)
call S()
argglobal
enew
call S()
wincmd p
call S()
wincmd j
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal
wincmd p
call S()
argadd
call S()
close
argglobal
next
arglocal c.x d.y
call S()
args
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal a.x
wincmd c
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd j
call S()
argdelete b.x c.x
echo execute('args')
argadd sp\ ace.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
2argument
call S()
arglocal
only
argdelete b.x c.x
argglobal a.x
close
call S()
echo argc(9) argc(-1) argc(0)
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
only
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
arglocal *.x
args d.y
arglocal!
echo execute('args')
arglocal!
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd
argdelete b.x c.x
call S()
args
arglocal *.x
echo arglistid(9)
wincmd j
next
2argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args *.x
echo arglistid(9)
split
call S()
first
$argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd w
first
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal
call S()
argdelete *
argadd
call S()
arglocal c.x d.y
arglocal!
previous
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd p
first
wincmd w
echo execute('args')
argadd d.y
wincmd w
call S()
$argument
call S()
next
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
last
next
echo argc(9) argc(-1) argc(0)
args *.x
argglobal a.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
vsplit
argadd d.y
argadd d.y
argdelete b.x c.x
args
call S()
argadd sp\ ace.x
call S()
argadd d.y
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit c.x
argadd d.y
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argdelete a.x
echo execute('args')
argglobal a.x
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
wincmd p
echo execute('args')
2argument
call S()
argadd
next
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args
wincmd p
call S()
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
wincmd c
argdelete b.x c.x
argdelete a.x
call S()
args
call S()
vsplit
next
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd
echo argc(9) argc(-1) argc(0)
call S()
wincmd c
call S()
argadd d.y
args d.y
argglobal a.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args d.y
argedit b.x
echo execute('args')
argdelete b.x c.x
call S()
argdelete a.x
call S()
first
2argument
call S()
args
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo execute('args')
$argument
call S()
echo arglistid(9)
wincmd j
args a.x b.x
call S()
argdelete *
call S()
argedit c.x
argdelete a.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
args
argadd
call S()
argglobal
args *.x
argglobal a.x
argdelete *
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
new
call S()
argadd
2argument
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
echo argc(9) argc(-1) argc(0)
argglobal a.x
echo arglistid(9)
first
call S()
echo arglistid(9)
argdelete a.x
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argadd d.y
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argedit c.x
close
argadd sp\ ace.x
call S()
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
wincmd w
echo execute('args')
2argument
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
wincmd j
echo argc(9) argc(-1) argc(0)
echo execute('args')
wincmd w
call S()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! S() abort
  let r = []
  for w in range(1, winnr('$'))
    call add(r, [w, argc(w), argv(-1, w), arglistid(w), argv(0, w)])
  endfor
  echo string(r) argc() argidx() string(argv()) argc(-1) string(argv(-1, -1)) arglistid() bufname('%')
endfunction
argglobal
echo arglistid(1, 1) arglistid(1, 2) arglistid(1, -1)
call S()
wincmd w
split
call S()
previous
call S()
