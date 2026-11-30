for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd w
call F()
arglocal
call F()
2argdelete
call F()
0argadd a.x
call F()
bprevious
call F()
argglobal
call F()
arglocal a.x c.x d.y
call F()
$argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd
0argadd a.x
argadd c.x
call F()
arglocal
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argdelete
next
call F()
2argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argdelete
close
call F()
argadd c.x
argedit c.x
call F()
arglocal a.x c.x d.y
call F()
argadd d.y
call F()
2argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit sp\ ace.x
call F()
edit sp\ ace.x
call F()
argdelete a.x
argdelete a.x
call F()
previous
call F()
last
next
arglocal a.x c.x d.y
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd p
wincmd w
edit a.x
call F()
arglocal a.x c.x d.y
argadd c.x
first
call F()
argedit b.x
call F()
0argadd a.x
arglocal a.x c.x d.y
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
enew
arglocal a.x c.x d.y
call F()
previous
edit d.y
call F()
2argument
argedit b.x
call F()
edit sp\ ace.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bnext
call F()
next
call F()
argdelete a.x
call F()
bnext
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argument
call F()
vsplit
$argdelete
call F()
edit a.x
2argument
wincmd w
call F()
wincmd w
call F()
argadd
call F()
0argadd a.x
call F()
next
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argdelete
call F()
argadd c.x
call F()
vsplit
bprevious
arglocal
call F()
$argdelete
call F()
$argument
call F()
enew
arglocal
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit d.y
call F()
last
argglobal b.x
call F()
wincmd w
call F()
argedit c.x
arglocal a.x c.x d.y
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd w
argedit b.x
enew
call F()
bnext
edit sp\ ace.x
call F()
previous
call F()
argglobal b.x
argdelete *
call F()
wincmd p
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
1argdelete
call F()
2argdelete
1argdelete
call F()
argglobal
argdelete *
call F()
wincmd p
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argdelete
call F()
bprevious
call F()
argadd
only
$argument
argadd
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argedit b.x
args *.x
enew
call F()
vnew
edit d.y
argedit b.x
argedit c.x
call F()
argglobal b.x
call F()
only
call F()
enew
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
enew
argedit b.x
argglobal
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argument
only
call F()
close
call F()
last
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit sp\ ace.x
call F()
argglobal
wincmd p
args *.x
call F()
edit sp\ ace.x
wincmd w
vnew
argedit b.x
call F()
$argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal b.x
call F()
vsplit
call F()
only
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args *.x
call F()
next
call F()
0argadd a.x
call F()
2argdelete
call F()
vsplit
call F()
argedit b.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bprevious
call F()
wincmd w
call F()
args *.x
close
wincmd w
call F()
enew
split
call F()
first
1argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argdelete
call F()
only
call F()
argglobal b.x
call F()
$argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit d.y
call F()
bprevious
only
edit d.y
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bprevious
1argdelete
argdelete *
only
vsplit
call F()
$argument
call F()
arglocal a.x c.x d.y
edit c.x
call F()
previous
wincmd w
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd w
call F()
vsplit
argadd
argglobal b.x
call F()
bnext
call F()
argadd
call F()
edit c.x
$argument
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argedit b.x
call F()
argedit c.x
call F()
$argdelete
call F()
args *.x
call F()
1argdelete
bprevious
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd
argglobal b.x
call F()
argdelete b.x
call F()
close
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit c.x
argdelete *
call F()
2argdelete
argadd c.x
call F()
first
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
close
call F()
arglocal a.x c.x d.y
call F()
args *.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal
argadd
call F()
split
call F()
last
edit a.x
argdelete b.x
args a.x b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
split
argdelete *
call F()
only
previous
call F()
argadd d.y
call F()
bprevious
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argedit b.x
argdelete *
call F()
args *.x
$argdelete
bprevious
call F()
edit d.y
call F()
edit c.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bprevious
call F()
argadd d.y
last
call F()
vsplit
call F()
argedit b.x
vsplit
call F()
argdelete *
call F()
arglocal
call F()
2argument
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vnew
call F()
next
call F()
close
call F()
edit d.y
call F()
argedit c.x
$argdelete
call F()
args a.x b.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
call F()
args a.x b.x c.x
call F()
argglobal
call F()
bprevious
argdelete a.x
call F()
args a.x b.x c.x
call F()
argglobal
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argument
call F()
previous
argglobal
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vnew
call F()
first
bnext
call F()
wincmd w
call F()
bprevious
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
1argdelete
argadd c.x
args *.x
0argadd a.x
argadd
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vsplit
argglobal b.x
call F()
edit d.y
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argdelete
bnext
call F()
edit sp\ ace.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
1argdelete
call F()
enew
call F()
arglocal a.x c.x d.y
argdelete a.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd
edit sp\ ace.x
call F()
2argument
call F()
next
only
call F()
wincmd w
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd c.x
call F()
enew
call F()
argdelete b.x
argglobal b.x
bnext
call F()
1argdelete
call F()
edit sp\ ace.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argdelete
call F()
argglobal
args *.x
call F()
arglocal a.x c.x d.y
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete b.x
call F()
argadd d.y
call F()
argglobal
call F()
1argdelete
call F()
argedit c.x
call F()
bprevious
call F()
split
argadd
call F()
bnext
call F()
wincmd p
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit d.y
call F()
wincmd w
call F()
2argument
call F()
last
call F()
last
split
only
next
call F()
arglocal a.x c.x d.y
call F()
0argadd a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete b.x
argdelete b.x
call F()
next
wincmd w
call F()
argdelete b.x
call F()
first
call F()
argedit c.x
edit c.x
$argument
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal
call F()
edit a.x
call F()
vsplit
next
call F()
$argdelete
call F()
enew
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
previous
call F()
argdelete *
call F()
argdelete a.x
call F()
$argdelete
split
call F()
wincmd p
call F()
bprevious
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argdelete
call F()
last
edit d.y
call F()
$argdelete
call F()
argglobal
call F()
$argdelete
call F()
argdelete a.x
call F()
argadd c.x
call F()
args *.x
edit a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argument
call F()
arglocal
call F()
argadd c.x
vsplit
1argdelete
argadd d.y
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argument
call F()
edit d.y
call F()
previous
args *.x
call F()
edit c.x
enew
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args a.x b.x c.x
call F()
1argdelete
edit d.y
call F()
argglobal b.x
call F()
wincmd w
call F()
argglobal b.x
edit sp\ ace.x
call F()
args a.x b.x
call F()
vsplit
call F()
args a.x b.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vsplit
1argdelete
split
call F()
previous
call F()
0argadd a.x
call F()
argdelete *
call F()
vnew
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit sp\ ace.x
call F()
first
argdelete a.x
call F()
argdelete a.x
call F()
args *.x
previous
call F()
only
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal
call F()
edit c.x
argadd
call F()
last
argedit c.x
only
call F()
next
bprevious
call F()
bnext
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
only
call F()
argadd
call F()
next
call F()
bnext
argadd
call F()
arglocal
wincmd w
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
call F()
vnew
call F()
arglocal
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argument
call F()
first
argglobal
last
call F()
1argdelete
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
previous
2argument
last
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args a.x b.x c.x
call F()
argglobal
call F()
split
call F()
argadd d.y
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit c.x
call F()
enew
call F()
2argdelete
only
call F()
enew
call F()
edit a.x
call F()
$argument
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit sp\ ace.x
call F()
arglocal
call F()
arglocal a.x c.x d.y
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argedit c.x
call F()
args a.x b.x
call F()
first
previous
call F()
vnew
arglocal a.x c.x d.y
call F()
argadd
call F()
edit sp\ ace.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete *
bnext
call F()
bnext
call F()
previous
wincmd w
first
edit sp\ ace.x
call F()
vnew
call F()
only
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete a.x
call F()
args a.x b.x
call F()
2argdelete
call F()
edit c.x
arglocal a.x c.x d.y
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
call F()
bnext
edit d.y
call F()
vsplit
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argdelete
split
next
call F()
argadd c.x
call F()
argdelete *
only
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete a.x
call F()
next
0argadd a.x
call F()
arglocal a.x c.x d.y
call F()
argdelete a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal b.x
args a.x b.x
call F()
enew
argadd
argedit c.x
call F()
next
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
only
0argadd a.x
call F()
arglocal a.x c.x d.y
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit d.y
args a.x b.x c.x
call F()
vnew
argedit b.x
call F()
argedit c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
args a.x b.x
call F()
argadd d.y
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit a.x
close
arglocal a.x c.x d.y
call F()
bnext
call F()
arglocal a.x c.x d.y
call F()
$argument
wincmd w
argglobal
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete b.x
call F()
next
edit a.x
previous
argedit b.x
call F()
args *.x
argedit c.x
$argument
argadd d.y
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd p
call F()
argglobal
call F()
argedit c.x
call F()
wincmd p
call F()
arglocal
call F()
$argument
call F()
argedit c.x
wincmd p
call F()
next
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal a.x c.x d.y
call F()
bnext
only
call F()
args a.x b.x
enew
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal
wincmd p
argadd
only
close
call F()
args a.x b.x
call F()
1argdelete
call F()
argedit b.x
call F()
argdelete a.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args a.x b.x
args a.x b.x
first
call F()
vnew
call F()
previous
previous
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argument
edit d.y
call F()
close
call F()
bnext
call F()
edit d.y
edit sp\ ace.x
enew
call F()
arglocal a.x c.x d.y
call F()
edit c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bprevious
call F()
args a.x b.x
call F()
vsplit
call F()
first
bprevious
call F()
bprevious
vsplit
call F()
arglocal a.x c.x d.y
split
call F()
bnext
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd
call F()
argedit b.x
argdelete *
call F()
argdelete b.x
edit sp\ ace.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
call F()
bprevious
call F()
argedit c.x
call F()
close
call F()
argdelete b.x
2argument
call F()
argdelete *
call F()
1argdelete
call F()
argedit c.x
edit d.y
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete *
$argument
argedit c.x
call F()
argedit c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
last
edit d.y
call F()
arglocal
call F()
1argdelete
call F()
0argadd a.x
first
args a.x b.x
call F()
next
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit a.x
call F()
arglocal
call F()
argadd
args a.x b.x
call F()
args a.x b.x c.x
call F()
previous
call F()
argedit b.x
call F()
edit a.x
call F()
0argadd a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
enew
call F()
args a.x b.x c.x
argdelete a.x
edit d.y
call F()
wincmd w
argdelete b.x
call F()
argdelete *
arglocal
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vnew
edit d.y
1argdelete
argdelete a.x
call F()
args a.x b.x c.x
call F()
2argdelete
call F()
close
call F()
arglocal
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args a.x b.x c.x
only
call F()
only
call F()
bprevious
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
close
call F()
arglocal a.x c.x d.y
call F()
arglocal
enew
args a.x b.x c.x
call F()
edit c.x
edit sp\ ace.x
call F()
edit d.y
call F()
argglobal b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
split
call F()
argdelete *
argdelete b.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
1argdelete
next
argadd d.y
call F()
bprevious
call F()
argdelete *
only
first
call F()
2argument
call F()
argdelete a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
enew
args a.x b.x c.x
edit c.x
argadd
call F()
previous
$argument
arglocal a.x c.x d.y
call F()
wincmd p
call F()
args *.x
call F()
wincmd p
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args *.x
call F()
vsplit
args a.x b.x
args a.x b.x
call F()
0argadd a.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argdelete
arglocal a.x c.x d.y
2argument
call F()
argadd d.y
call F()
args a.x b.x
call F()
argglobal
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
enew
call F()
argglobal b.x
argadd d.y
call F()
last
call F()
args *.x
call F()
next
call F()
argedit c.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
next
args *.x
args *.x
call F()
argglobal b.x
call F()
arglocal
call F()
argadd d.y
argglobal
call F()
next
call F()
args a.x b.x c.x
call F()
next
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args a.x b.x c.x
call F()
argglobal b.x
call F()
close
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bprevious
call F()
wincmd p
call F()
argadd d.y
argadd
call F()
split
argglobal
call F()
$argdelete
first
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argument
argglobal
call F()
args *.x
call F()
previous
call F()
2argdelete
call F()
2argument
argadd
vsplit
call F()
vnew
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
0argadd a.x
call F()
wincmd w
edit d.y
first
call F()
edit d.y
argdelete *
call F()
vsplit
call F()
argdelete a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
previous
wincmd w
argdelete a.x
vnew
call F()
wincmd p
call F()
only
call F()
argglobal b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
only
call F()
wincmd w
previous
call F()
only
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete b.x
call F()
2argument
call F()
args a.x b.x c.x
call F()
edit c.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit sp\ ace.x
call F()
argdelete *
$argument
call F()
argdelete a.x
edit c.x
0argadd a.x
edit a.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
close
edit sp\ ace.x
call F()
argdelete *
argglobal b.x
argdelete a.x
wincmd p
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
enew
call F()
edit a.x
call F()
close
first
2argument
argglobal b.x
call F()
2argdelete
call F()
only
call F()
argglobal b.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argdelete
call F()
enew
call F()
argedit c.x
call F()
edit a.x
edit sp\ ace.x
call F()
close
call F()
split
argedit b.x
argdelete *
call F()
$argument
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit a.x
argedit b.x
call F()
argglobal b.x
call F()
$argument
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argument
call F()
wincmd p
call F()
arglocal a.x c.x d.y
only
call F()
$argdelete
wincmd w
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit sp\ ace.x
$argdelete
enew
call F()
argadd
call F()
2argument
edit c.x
enew
call F()
argdelete b.x
call F()
previous
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit c.x
argglobal
argedit c.x
call F()
previous
arglocal
call F()
argadd c.x
vsplit
call F()
argedit b.x
args a.x b.x c.x
argadd d.y
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete *
0argadd a.x
call F()
argadd
call F()
edit d.y
call F()
wincmd w
call F()
$argument
wincmd p
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argdelete
previous
call F()
argadd d.y
call F()
edit d.y
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argdelete
call F()
edit a.x
call F()
vsplit
call F()
$argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd w
argdelete a.x
call F()
2argdelete
call F()
args a.x b.x c.x
call F()
first
call F()
argadd c.x
call F()
next
argedit c.x
call F()
arglocal a.x c.x d.y
call F()
argedit c.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args *.x
last
argglobal b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd w
call F()
edit a.x
last
call F()
argedit c.x
call F()
1argdelete
call F()
argadd d.y
call F()
last
call F()
$argdelete
call F()
next
call F()
bnext
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bprevious
call F()
argadd d.y
split
call F()
first
vsplit
call F()
argglobal
args a.x b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argdelete
call F()
$argument
call F()
args a.x b.x c.x
call F()
enew
arglocal
2argdelete
wincmd w
vnew
argglobal
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
close
call F()
close
edit a.x
args a.x b.x c.x
call F()
vsplit
$argdelete
previous
call F()
args a.x b.x
call F()
edit c.x
call F()
0argadd a.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bnext
call F()
args a.x b.x
edit a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit d.y
call F()
2argument
call F()
wincmd w
call F()
edit a.x
call F()
argglobal
argadd d.y
args a.x b.x c.x
call F()
args a.x b.x c.x
split
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
vsplit
call F()
argdelete b.x
argdelete a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal
call F()
wincmd w
argglobal
call F()
$argdelete
edit sp\ ace.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal
args a.x b.x c.x
call F()
argglobal
call F()
previous
wincmd p
bnext
first
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
enew
wincmd w
split
call F()
wincmd p
edit a.x
call F()
edit d.y
argadd c.x
call F()
argdelete b.x
call F()
vnew
call F()
vnew
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd w
previous
call F()
argdelete a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vnew
argadd
next
first
call F()
edit c.x
call F()
args a.x b.x
call F()
wincmd w
argadd c.x
call F()
$argdelete
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argedit b.x
call F()
2argdelete
call F()
2argument
call F()
argadd
call F()
arglocal
edit sp\ ace.x
argdelete *
call F()
args a.x b.x c.x
edit sp\ ace.x
call F()
2argdelete
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd
call F()
1argdelete
1argdelete
call F()
bprevious
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
call F()
close
next
call F()
argadd c.x
call F()
1argdelete
argdelete a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argedit c.x
argedit c.x
argglobal
call F()
vnew
call F()
argdelete b.x
call F()
args *.x
call F()
argadd d.y
argadd c.x
call F()
argadd c.x
call F()
argdelete b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
0argadd a.x
vsplit
call F()
args a.x b.x
call F()
close
call F()
args *.x
call F()
$argdelete
call F()
edit sp\ ace.x
call F()
arglocal a.x c.x d.y
$argument
argglobal
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal
bprevious
call F()
edit d.y
argedit c.x
argadd
call F()
argdelete *
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argdelete
arglocal
call F()
bprevious
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal
call F()
first
only
previous
call F()
edit d.y
argglobal b.x
call F()
argedit c.x
call F()
split
call F()
2argument
call F()
argdelete a.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit sp\ ace.x
only
wincmd p
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal a.x c.x d.y
argedit c.x
vsplit
argglobal b.x
2argument
arglocal a.x c.x d.y
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
first
enew
call F()
argedit c.x
call F()
argadd
close
$argdelete
edit d.y
argdelete b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd w
call F()
argadd c.x
last
argdelete *
call F()
first
call F()
enew
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
call F()
next
call F()
only
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete *
argdelete a.x
call F()
next
call F()
wincmd p
call F()
next
call F()
args *.x
call F()
bprevious
call F()
vsplit
call F()
1argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit c.x
call F()
edit a.x
call F()
argadd c.x
call F()
close
call F()
argadd
only
argglobal
bnext
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
call F()
only
call F()
only
call F()
1argdelete
call F()
arglocal
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
last
call F()
bnext
call F()
edit a.x
enew
call F()
argdelete b.x
call F()
argadd c.x
argedit c.x
call F()
argedit c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argedit b.x
call F()
edit d.y
arglocal a.x c.x d.y
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
first
2argument
call F()
arglocal
call F()
argglobal b.x
bnext
call F()
args *.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args *.x
call F()
argglobal
call F()
close
call F()
previous
call F()
args *.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete *
call F()
vnew
edit sp\ ace.x
call F()
edit d.y
call F()
argglobal b.x
args a.x b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bnext
call F()
argdelete b.x
call F()
split
call F()
vsplit
call F()
argadd
wincmd w
edit sp\ ace.x
wincmd p
args *.x
2argument
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argument
arglocal
last
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit c.x
argadd c.x
first
$argdelete
call F()
1argdelete
call F()
argedit b.x
call F()
edit c.x
args a.x b.x c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal a.x c.x d.y
call F()
only
call F()
args *.x
call F()
edit a.x
edit sp\ ace.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args a.x b.x
argdelete b.x
argdelete b.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal b.x
call F()
1argdelete
call F()
argdelete a.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
split
call F()
wincmd p
call F()
vnew
bprevious
argglobal
call F()
2argdelete
edit d.y
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
next
argadd c.x
call F()
argdelete a.x
2argdelete
call F()
edit sp\ ace.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argument
call F()
argedit c.x
call F()
$argdelete
call F()
enew
call F()
previous
call F()
last
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
0argadd a.x
call F()
argedit b.x
call F()
argdelete a.x
call F()
first
call F()
next
argadd d.y
call F()
args *.x
call F()
arglocal a.x c.x d.y
argedit b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
1argdelete
call F()
edit d.y
call F()
argglobal b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit a.x
call F()
argedit b.x
call F()
only
argdelete b.x
1argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete b.x
vsplit
call F()
argglobal b.x
call F()
$argdelete
call F()
bnext
call F()
argadd c.x
call F()
argdelete b.x
vnew
call F()
edit d.y
next
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argedit b.x
call F()
$argdelete
call F()
first
call F()
bnext
call F()
previous
call F()
previous
edit c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal
last
call F()
vnew
first
call F()
edit c.x
args a.x b.x c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd c.x
previous
previous
call F()
edit c.x
call F()
1argdelete
edit c.x
call F()
argedit b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit d.y
arglocal a.x c.x d.y
call F()
argglobal b.x
call F()
bprevious
call F()
$argdelete
wincmd w
edit a.x
call F()
edit d.y
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
1argdelete
argglobal
call F()
first
call F()
arglocal a.x c.x d.y
bprevious
call F()
next
bprevious
edit a.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bprevious
call F()
only
call F()
arglocal
vnew
call F()
argadd c.x
args a.x b.x
args a.x b.x c.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argdelete
call F()
previous
call F()
argglobal b.x
call F()
args *.x
call F()
bnext
argadd c.x
call F()
2argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd c.x
call F()
vnew
call F()
wincmd p
call F()
bprevious
call F()
argglobal b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit sp\ ace.x
arglocal
0argadd a.x
call F()
argdelete a.x
call F()
wincmd p
call F()
argglobal b.x
0argadd a.x
call F()
only
call F()
2argument
call F()
argadd
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit d.y
call F()
argdelete a.x
call F()
args a.x b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
first
call F()
edit sp\ ace.x
call F()
vnew
call F()
bnext
arglocal a.x c.x d.y
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
0argadd a.x
call F()
previous
call F()
bnext
call F()
argdelete a.x
call F()
wincmd p
call F()
close
call F()
next
call F()
argedit c.x
call F()
2argdelete
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argument
split
call F()
argedit b.x
call F()
2argument
call F()
next
call F()
edit c.x
call F()
args *.x
call F()
wincmd w
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal
call F()
2argdelete
vsplit
call F()
edit sp\ ace.x
argdelete a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
2argument
0argadd a.x
call F()
enew
call F()
argadd
vsplit
argdelete *
call F()
edit d.y
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argdelete
call F()
vnew
call F()
vsplit
split
argglobal
call F()
argdelete b.x
2argument
call F()
argadd c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argument
close
argadd
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal a.x c.x d.y
call F()
argedit c.x
previous
call F()
previous
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vsplit
$argument
call F()
$argument
edit sp\ ace.x
vsplit
close
call F()
argedit b.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit sp\ ace.x
call F()
$argument
call F()
argglobal b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete b.x
argadd
args a.x b.x
call F()
vnew
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
previous
call F()
args a.x b.x
call F()
close
call F()
argadd
call F()
1argdelete
call F()
edit c.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args a.x b.x c.x
call F()
next
0argadd a.x
arglocal
split
call F()
first
call F()
argedit b.x
argglobal
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd
call F()
argglobal
call F()
edit c.x
call F()
last
edit d.y
call F()
argadd d.y
call F()
bprevious
vsplit
call F()
only
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
close
call F()
argdelete a.x
call F()
argdelete a.x
wincmd p
call F()
edit a.x
call F()
previous
call F()
bnext
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete a.x
call F()
edit d.y
call F()
argedit b.x
vsplit
wincmd w
call F()
argdelete a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argdelete
call F()
wincmd p
wincmd w
call F()
edit sp\ ace.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
call F()
next
call F()
bnext
call F()
arglocal
previous
call F()
previous
call F()
split
call F()
edit d.y
call F()
argedit c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args a.x b.x
call F()
bnext
call F()
last
argadd c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit c.x
call F()
2argdelete
call F()
argedit b.x
next
argdelete *
argglobal
call F()
args *.x
call F()
$argument
next
call F()
1argdelete
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal b.x
previous
first
call F()
argedit b.x
call F()
argedit c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete *
call F()
args a.x b.x
call F()
$argument
argadd d.y
call F()
bnext
previous
argglobal
call F()
argadd
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argument
call F()
args a.x b.x
enew
call F()
argedit c.x
call F()
bprevious
call F()
next
call F()
arglocal
call F()
edit a.x
arglocal a.x c.x d.y
call F()
close
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argument
call F()
edit d.y
argedit b.x
call F()
enew
call F()
first
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argdelete
wincmd w
vnew
arglocal
last
previous
call F()
edit a.x
enew
vsplit
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
1argdelete
args *.x
argadd
edit d.y
wincmd w
argedit c.x
call F()
edit a.x
call F()
argdelete a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete *
call F()
close
only
call F()
split
call F()
argdelete *
only
call F()
argdelete *
argadd
call F()
argadd
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bprevious
argadd c.x
call F()
edit a.x
edit d.y
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bprevious
call F()
$argument
call F()
only
call F()
argglobal
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argument
call F()
argedit c.x
call F()
vnew
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
previous
call F()
vsplit
call F()
argglobal
only
call F()
argedit b.x
call F()
last
args a.x b.x c.x
split
call F()
bprevious
argedit b.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vnew
call F()
argedit b.x
call F()
vnew
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete *
call F()
edit d.y
call F()
0argadd a.x
call F()
args *.x
call F()
arglocal a.x c.x d.y
close
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argument
0argadd a.x
2argdelete
argdelete b.x
args a.x b.x c.x
call F()
wincmd w
call F()
enew
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal a.x c.x d.y
call F()
vnew
call F()
enew
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argument
call F()
1argdelete
call F()
last
call F()
previous
0argadd a.x
argadd d.y
call F()
argedit c.x
last
call F()
2argument
first
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
last
call F()
argdelete a.x
call F()
vnew
call F()
wincmd w
wincmd w
call F()
argdelete b.x
call F()
argdelete *
call F()
argadd c.x
call F()
vsplit
args a.x b.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
only
argadd c.x
argedit c.x
argdelete a.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal a.x c.x d.y
call F()
last
bprevious
argdelete a.x
call F()
$argdelete
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal
first
enew
call F()
argdelete a.x
argedit b.x
call F()
argadd d.y
call F()
edit sp\ ace.x
call F()
$argument
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd p
call F()
wincmd w
call F()
previous
call F()
argadd c.x
call F()
last
call F()
only
call F()
argglobal
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
0argadd a.x
call F()
edit sp\ ace.x
call F()
edit c.x
arglocal a.x c.x d.y
first
argdelete b.x
2argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete b.x
call F()
args *.x
call F()
$argument
call F()
vnew
call F()
bprevious
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete a.x
vsplit
argglobal
call F()
argadd c.x
call F()
vsplit
call F()
argdelete b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
first
argadd d.y
call F()
args *.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
last
call F()
edit a.x
argglobal
last
vnew
call F()
edit sp\ ace.x
args *.x
argadd c.x
first
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd p
call F()
wincmd w
call F()
1argdelete
argglobal
call F()
argedit c.x
call F()
2argdelete
$argdelete
call F()
vnew
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete *
enew
previous
$argdelete
edit sp\ ace.x
call F()
argedit c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vsplit
call F()
$argdelete
call F()
argedit c.x
call F()
argadd
call F()
argglobal
vsplit
call F()
2argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete *
argedit c.x
close
wincmd p
call F()
argedit b.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit d.y
bnext
call F()
argedit b.x
2argument
call F()
first
args *.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal a.x c.x d.y
$argument
argedit b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit a.x
2argument
argadd
call F()
args *.x
call F()
edit c.x
call F()
argedit b.x
call F()
edit c.x
previous
bnext
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
enew
argdelete b.x
vsplit
next
call F()
args a.x b.x c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd p
call F()
vnew
argadd d.y
call F()
argadd d.y
argedit c.x
call F()
edit d.y
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
previous
split
call F()
args a.x b.x c.x
call F()
previous
call F()
argedit b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit sp\ ace.x
argglobal
call F()
$argument
args a.x b.x
call F()
only
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args a.x b.x
call F()
vnew
call F()
edit c.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal
first
call F()
split
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vsplit
call F()
args a.x b.x c.x
call F()
2argdelete
call F()
2argdelete
call F()
split
call F()
bnext
arglocal a.x c.x d.y
call F()
argadd d.y
argadd
argdelete b.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete *
call F()
args a.x b.x
call F()
arglocal
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete b.x
call F()
args a.x b.x
2argdelete
call F()
last
argdelete b.x
call F()
first
call F()
2argument
2argument
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd w
args a.x b.x c.x
call F()
bprevious
argdelete *
2argument
only
argglobal
args a.x b.x
arglocal
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit d.y
call F()
first
call F()
argadd c.x
call F()
enew
call F()
0argadd a.x
call F()
2argument
call F()
2argument
call F()
arglocal a.x c.x d.y
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
first
call F()
2argdelete
argdelete *
call F()
enew
argedit b.x
call F()
enew
call F()
wincmd w
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
1argdelete
call F()
wincmd p
argdelete a.x
wincmd w
edit sp\ ace.x
call F()
args a.x b.x
call F()
argedit c.x
edit c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete *
call F()
argedit c.x
call F()
1argdelete
call F()
edit d.y
argdelete b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
split
call F()
enew
close
wincmd w
call F()
vsplit
call F()
1argdelete
argedit c.x
call F()
2argument
call F()
$argdelete
call F()
argadd c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
previous
argdelete b.x
argdelete *
call F()
edit d.y
call F()
bnext
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vsplit
call F()
next
argedit c.x
edit d.y
call F()
args a.x b.x
next
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vnew
argedit b.x
call F()
0argadd a.x
call F()
only
0argadd a.x
call F()
argadd d.y
call F()
arglocal a.x c.x d.y
call F()
edit d.y
call F()
1argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal b.x
call F()
edit sp\ ace.x
edit c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
close
edit d.y
call F()
vsplit
call F()
args a.x b.x c.x
only
call F()
args a.x b.x
next
call F()
2argument
split
call F()
arglocal a.x c.x d.y
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal b.x
call F()
argadd d.y
call F()
arglocal
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
last
call F()
arglocal
call F()
edit a.x
vsplit
arglocal
wincmd w
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
1argdelete
close
argdelete b.x
call F()
argglobal
call F()
argdelete *
previous
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal
call F()
argdelete a.x
edit c.x
argdelete *
call F()
vsplit
call F()
2argdelete
edit sp\ ace.x
0argadd a.x
call F()
last
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
first
call F()
arglocal a.x c.x d.y
call F()
argadd c.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete b.x
call F()
edit d.y
call F()
argadd d.y
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argument
edit d.y
call F()
argadd d.y
call F()
edit c.x
split
call F()
arglocal a.x c.x d.y
bnext
call F()
$argdelete
wincmd p
call F()
next
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd w
argadd d.y
call F()
edit sp\ ace.x
call F()
argglobal
edit a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit d.y
wincmd w
vsplit
call F()
edit d.y
call F()
argadd
first
wincmd w
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
first
call F()
argadd d.y
call F()
argadd
call F()
args a.x b.x
call F()
wincmd w
argadd
argglobal
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
close
call F()
$argument
call F()
argedit b.x
call F()
argadd d.y
1argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bnext
call F()
bnext
argglobal
call F()
argdelete b.x
vnew
call F()
argglobal
call F()
enew
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
0argadd a.x
args a.x b.x
call F()
argglobal b.x
argedit b.x
call F()
wincmd w
arglocal
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit d.y
call F()
last
close
call F()
previous
$argdelete
call F()
$argdelete
call F()
wincmd p
call F()
edit sp\ ace.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bprevious
call F()
edit a.x
vsplit
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal a.x c.x d.y
call F()
wincmd p
call F()
argglobal
call F()
enew
call F()
argdelete *
call F()
argdelete a.x
call F()
bnext
call F()
2argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete a.x
call F()
2argdelete
call F()
argdelete *
call F()
only
call F()
$argdelete
call F()
vsplit
2argdelete
call F()
argglobal b.x
call F()
arglocal
call F()
argadd c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal
wincmd w
args *.x
call F()
1argdelete
call F()
argadd c.x
argglobal
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd
call F()
bprevious
arglocal
arglocal a.x c.x d.y
call F()
argglobal b.x
call F()
close
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal
edit sp\ ace.x
call F()
close
call F()
edit a.x
args a.x b.x
call F()
argdelete a.x
call F()
bprevious
wincmd w
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
call F()
argadd
arglocal a.x c.x d.y
enew
call F()
1argdelete
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vnew
only
arglocal
edit a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
0argadd a.x
call F()
bnext
bnext
call F()
previous
edit sp\ ace.x
0argadd a.x
call F()
2argument
bprevious
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal a.x c.x d.y
argdelete *
argadd
call F()
0argadd a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bnext
call F()
arglocal
call F()
$argument
last
$argument
argadd
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vnew
edit c.x
args a.x b.x c.x
call F()
vnew
call F()
split
enew
call F()
vnew
call F()
wincmd w
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal
call F()
edit sp\ ace.x
next
call F()
argdelete b.x
call F()
edit d.y
call F()
2argdelete
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
args a.x b.x
call F()
close
call F()
last
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd p
call F()
$argument
call F()
first
bprevious
vnew
call F()
wincmd p
call F()
args a.x b.x c.x
call F()
close
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit sp\ ace.x
call F()
argdelete *
argglobal b.x
bprevious
vsplit
argdelete *
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bprevious
edit d.y
call F()
next
call F()
2argument
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bnext
call F()
args *.x
call F()
split
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
previous
wincmd w
edit sp\ ace.x
call F()
first
call F()
args a.x b.x c.x
argdelete b.x
call F()
0argadd a.x
bprevious
call F()
$argument
call F()
0argadd a.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete a.x
call F()
2argdelete
call F()
$argdelete
argglobal
2argument
call F()
argedit c.x
argdelete b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal
argedit b.x
only
call F()
arglocal
call F()
1argdelete
call F()
previous
0argadd a.x
call F()
2argument
argedit c.x
close
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
only
edit d.y
call F()
argdelete *
call F()
first
call F()
enew
call F()
argadd d.y
edit d.y
call F()
edit a.x
first
call F()
argdelete b.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argdelete
edit a.x
argdelete b.x
call F()
$argument
call F()
next
split
call F()
args a.x b.x c.x
call F()
argadd c.x
call F()
vnew
argdelete *
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argdelete
call F()
vnew
edit a.x
split
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
close
split
$argument
last
call F()
bnext
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
close
wincmd w
call F()
1argdelete
call F()
next
call F()
last
edit a.x
call F()
args a.x b.x c.x
argdelete a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
call F()
argdelete b.x
vsplit
call F()
argdelete a.x
call F()
next
2argument
vsplit
2argument
argdelete b.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vnew
call F()
argadd
call F()
argedit c.x
argglobal
call F()
1argdelete
call F()
first
call F()
edit sp\ ace.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit d.y
call F()
arglocal
0argadd a.x
call F()
args a.x b.x
call F()
edit sp\ ace.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
next
last
1argdelete
call F()
argadd d.y
call F()
argadd d.y
call F()
argadd c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd
args *.x
argdelete b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete b.x
0argadd a.x
call F()
2argument
call F()
0argadd a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argedit c.x
last
argdelete *
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd c.x
call F()
edit sp\ ace.x
edit sp\ ace.x
call F()
only
call F()
wincmd p
call F()
only
call F()
1argdelete
call F()
only
only
only
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args *.x
args *.x
call F()
argadd d.y
call F()
2argdelete
call F()
argedit b.x
argadd c.x
argedit b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
close
edit a.x
edit sp\ ace.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal b.x
argedit c.x
enew
call F()
argglobal
first
call F()
vsplit
1argdelete
call F()
bprevious
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete *
only
1argdelete
call F()
2argument
call F()
edit c.x
call F()
args a.x b.x c.x
call F()
0argadd a.x
call F()
args *.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit sp\ ace.x
argadd d.y
2argdelete
first
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bnext
argadd d.y
call F()
argadd d.y
2argument
argglobal b.x
call F()
vsplit
edit d.y
call F()
0argadd a.x
edit d.y
argadd c.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
enew
call F()
argdelete a.x
enew
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vnew
call F()
bnext
call F()
arglocal a.x c.x d.y
argadd
call F()
argadd c.x
argadd
args a.x b.x
call F()
only
args a.x b.x
call F()
$argument
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args a.x b.x
argadd c.x
argdelete *
call F()
edit sp\ ace.x
call F()
argglobal b.x
argglobal b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bprevious
call F()
bprevious
2argument
args a.x b.x c.x
call F()
args *.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bprevious
call F()
vnew
2argdelete
call F()
arglocal
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit sp\ ace.x
call F()
args a.x b.x c.x
call F()
argadd d.y
call F()
bprevious
edit sp\ ace.x
call F()
argadd d.y
split
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argdelete
call F()
argglobal b.x
call F()
argdelete a.x
argglobal b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
previous
call F()
next
call F()
vnew
call F()
last
args a.x b.x c.x
call F()
args a.x b.x
call F()
vnew
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit sp\ ace.x
argadd c.x
argglobal
arglocal
args *.x
vsplit
edit c.x
arglocal
call F()
next
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete *
argedit b.x
call F()
2argument
call F()
edit d.y
call F()
enew
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete b.x
args a.x b.x c.x
call F()
args *.x
call F()
2argdelete
last
call F()
argdelete a.x
argglobal
call F()
argglobal b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit c.x
argedit c.x
call F()
split
wincmd p
call F()
arglocal
2argdelete
call F()
edit a.x
1argdelete
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
call F()
args a.x b.x c.x
edit c.x
close
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
next
argdelete a.x
call F()
args *.x
call F()
argadd d.y
0argadd a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vnew
call F()
$argument
call F()
arglocal a.x c.x d.y
2argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal a.x c.x d.y
call F()
split
bprevious
argdelete b.x
edit d.y
call F()
argglobal b.x
call F()
$argument
call F()
close
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit sp\ ace.x
call F()
argadd d.y
call F()
argadd
call F()
argadd d.y
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete b.x
only
call F()
argglobal
call F()
0argadd a.x
call F()
argdelete *
call F()
wincmd w
call F()
arglocal
call F()
argglobal
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal
call F()
args a.x b.x c.x
call F()
vsplit
argedit b.x
call F()
close
call F()
argdelete *
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
1argdelete
argdelete a.x
wincmd p
call F()
2argument
args *.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd
argedit c.x
call F()
enew
call F()
args a.x b.x c.x
call F()
2argument
argdelete a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit d.y
call F()
split
call F()
bnext
call F()
split
call F()
close
edit c.x
call F()
split
call F()
argdelete b.x
call F()
enew
call F()
last
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bprevious
call F()
argadd d.y
call F()
2argument
call F()
edit c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
1argdelete
call F()
first
call F()
argglobal
call F()
edit sp\ ace.x
edit sp\ ace.x
vsplit
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
first
call F()
argdelete b.x
argedit c.x
call F()
enew
call F()
close
call F()
bprevious
enew
args a.x b.x
call F()
argadd
vnew
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd w
call F()
first
argedit c.x
close
args *.x
call F()
argglobal
call F()
args a.x b.x
call F()
vsplit
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
first
call F()
arglocal a.x c.x d.y
call F()
wincmd p
call F()
enew
call F()
enew
call F()
bnext
argadd d.y
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
only
only
call F()
edit sp\ ace.x
call F()
first
call F()
close
call F()
args *.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete a.x
args a.x b.x c.x
call F()
argdelete *
enew
call F()
2argument
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argdelete
call F()
edit a.x
call F()
vsplit
vsplit
call F()
arglocal
call F()
edit c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit a.x
call F()
argadd c.x
wincmd w
argdelete b.x
edit a.x
call F()
edit c.x
argglobal b.x
next
call F()
close
edit a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
previous
bprevious
call F()
edit d.y
call F()
1argdelete
call F()
argedit c.x
$argdelete
call F()
arglocal a.x c.x d.y
call F()
argdelete *
call F()
close
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete a.x
call F()
1argdelete
call F()
arglocal a.x c.x d.y
arglocal
enew
call F()
first
args a.x b.x c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
close
call F()
first
argadd
argglobal
argadd d.y
call F()
$argument
argadd
call F()
argedit c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argedit c.x
call F()
argadd
argdelete b.x
call F()
bprevious
call F()
$argument
arglocal a.x c.x d.y
call F()
edit sp\ ace.x
argadd c.x
call F()
argedit b.x
edit c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args *.x
wincmd p
call F()
split
next
argadd d.y
0argadd a.x
only
call F()
previous
wincmd p
vnew
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
only
vnew
call F()
$argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args a.x b.x c.x
argglobal
args a.x b.x c.x
call F()
close
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args *.x
call F()
argglobal
only
call F()
last
call F()
argedit b.x
call F()
edit a.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
last
call F()
argglobal
call F()
argdelete *
call F()
arglocal
argdelete *
call F()
last
call F()
bnext
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd w
edit c.x
call F()
args *.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
enew
call F()
0argadd a.x
call F()
edit d.y
argadd
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd c.x
call F()
args a.x b.x c.x
call F()
0argadd a.x
call F()
edit sp\ ace.x
call F()
argdelete *
call F()
1argdelete
call F()
arglocal
call F()
args *.x
call F()
next
call F()
edit sp\ ace.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
argdelete *
call F()
arglocal
call F()
last
previous
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal
first
call F()
arglocal
call F()
argdelete a.x
call F()
argdelete a.x
call F()
only
call F()
bprevious
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
enew
call F()
arglocal a.x c.x d.y
call F()
arglocal a.x c.x d.y
edit c.x
call F()
argdelete *
bprevious
call F()
first
edit a.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
2argdelete
call F()
first
argglobal b.x
argglobal
argdelete b.x
call F()
$argdelete
call F()
edit sp\ ace.x
args a.x b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
last
call F()
argglobal
call F()
argglobal b.x
arglocal
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
1argdelete
call F()
arglocal a.x c.x d.y
call F()
2argdelete
edit a.x
call F()
close
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
last
call F()
argdelete a.x
call F()
$argdelete
call F()
argdelete *
2argument
call F()
close
next
$argument
vsplit
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal b.x
bprevious
call F()
argdelete a.x
call F()
bprevious
call F()
wincmd w
first
call F()
last
edit a.x
call F()
args a.x b.x c.x
argadd c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vnew
call F()
args a.x b.x
first
call F()
first
argdelete b.x
previous
call F()
argedit b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
split
args a.x b.x c.x
edit a.x
argadd c.x
argdelete a.x
arglocal
wincmd p
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete *
call F()
first
call F()
previous
call F()
2argdelete
arglocal
call F()
close
vsplit
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argdelete
last
call F()
edit sp\ ace.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
last
call F()
arglocal a.x c.x d.y
call F()
first
args *.x
call F()
arglocal a.x c.x d.y
bnext
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit sp\ ace.x
previous
2argument
call F()
argadd c.x
call F()
argedit b.x
previous
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd c.x
vnew
call F()
1argdelete
call F()
edit d.y
call F()
argadd
call F()
argedit c.x
call F()
split
argadd c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args *.x
edit c.x
close
call F()
bprevious
argedit b.x
call F()
vnew
argadd
call F()
edit c.x
call F()
arglocal a.x c.x d.y
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
first
call F()
last
call F()
close
call F()
bprevious
call F()
wincmd w
2argument
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
close
call F()
$argdelete
split
argedit c.x
call F()
arglocal
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bprevious
argadd d.y
call F()
wincmd w
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd w
args *.x
call F()
vnew
vnew
call F()
edit a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal
call F()
args a.x b.x c.x
wincmd p
argdelete a.x
call F()
argadd
call F()
close
call F()
close
only
split
vnew
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit c.x
arglocal
call F()
args a.x b.x c.x
call F()
argglobal
$argdelete
wincmd w
call F()
wincmd p
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit a.x
argdelete a.x
argadd
call F()
edit a.x
call F()
edit c.x
call F()
wincmd p
edit d.y
call F()
only
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bprevious
call F()
edit a.x
call F()
edit d.y
0argadd a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
enew
call F()
enew
call F()
wincmd w
call F()
argadd
call F()
2argument
$argument
call F()
edit c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd w
call F()
argadd c.x
call F()
args a.x b.x
enew
call F()
$argument
previous
call F()
args a.x b.x c.x
wincmd w
$argument
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
last
wincmd p
call F()
$argument
next
call F()
args *.x
enew
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argedit c.x
call F()
args *.x
call F()
2argdelete
first
enew
call F()
argdelete *
call F()
vnew
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args *.x
call F()
2argument
call F()
2argdelete
call F()
last
call F()
bnext
call F()
2argument
call F()
only
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd w
call F()
argadd
call F()
argdelete *
call F()
argglobal b.x
$argdelete
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd w
call F()
only
call F()
bnext
2argument
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vnew
call F()
previous
call F()
arglocal
call F()
args a.x b.x
call F()
wincmd p
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argglobal b.x
call F()
vnew
call F()
only
call F()
edit c.x
call F()
edit a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
enew
close
call F()
wincmd w
arglocal
call F()
args a.x b.x
$argdelete
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit d.y
call F()
args *.x
last
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal
$argdelete
call F()
bnext
call F()
2argument
call F()
args a.x b.x c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argedit c.x
call F()
only
call F()
edit a.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
0argadd a.x
wincmd p
call F()
2argument
call F()
argadd d.y
args a.x b.x c.x
first
call F()
$argdelete
call F()
last
call F()
2argdelete
call F()
argdelete b.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
bnext
args a.x b.x
call F()
argglobal
call F()
next
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args a.x b.x c.x
call F()
vsplit
call F()
argdelete b.x
vnew
edit d.y
argdelete *
call F()
edit d.y
argglobal b.x
call F()
previous
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete b.x
argadd d.y
bprevious
edit c.x
argdelete b.x
call F()
first
call F()
enew
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
wincmd w
next
call F()
2argdelete
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argedit b.x
2argument
argdelete *
args a.x b.x
call F()
args *.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
call F()
enew
argglobal
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vnew
call F()
vsplit
split
bprevious
call F()
wincmd p
call F()
argadd
call F()
argadd
call F()
arglocal
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
arglocal a.x c.x d.y
2argdelete
edit d.y
call F()
edit a.x
first
2argument
call F()
edit sp\ ace.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argdelete *
call F()
split
call F()
$argument
vsplit
enew
call F()
argdelete b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argdelete
call F()
0argadd a.x
call F()
last
argedit c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
vsplit
call F()
next
2argument
call F()
close
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
first
call F()
split
edit sp\ ace.x
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
enew
only
call F()
close
call F()
vnew
call F()
next
argdelete a.x
0argadd a.x
call F()
args a.x b.x c.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
argadd d.y
call F()
split
argdelete a.x
next
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
0argadd a.x
args a.x b.x c.x
call F()
edit c.x
call F()
argdelete b.x
call F()
argadd c.x
bprevious
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
args a.x b.x c.x
call F()
close
argadd
call F()
split
call F()
bprevious
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argument
args *.x
call F()
edit c.x
call F()
argdelete b.x
call F()
edit c.x
call F()
args *.x
arglocal
2argdelete
wincmd p
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
$argdelete
call F()
argedit c.x
call F()
wincmd w
call F()
wincmd w
call F()
0argadd a.x
split
call F()
bprevious
call F()
argglobal b.x
call F()
call F()
"---
for f in ["a.x", "b.x", "c.x", "d.y", "sp ace.x"]
  call writefile(["l"], f)
endfor
function! F() abort
  let o = execute('file')
  echo substitute(o, '\n', '|', 'g') argidx() argc() winnr()
endfunction
edit sp\ ace.x
call F()
args a.x b.x c.x
argdelete a.x
call F()
argdelete a.x
args a.x b.x c.x
call F()
argedit b.x
call F()
argglobal
0argadd a.x
call F()
last
call F()
call F()
