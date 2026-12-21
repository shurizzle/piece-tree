for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set wfb
split
echo &wfb &g:wfb
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
setlocal wfb
new
echo &wfb &g:wfb getwinvar(1, '&wfb') getwinvar(2, '&wfb')
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
set wfb
e b.x
e a.x
e
enew
echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
set wfb
e! b.x
echo bufname() &wfb
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
set wfb
enew!
echo bufname() &wfb
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
e b.x
set wfb
b 1
b! 1
echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
e b.x
set wfb
bnext
sbuffer 1
echo winnr('$') bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
e b.x
set wfb
exe "normal \<C-^>"
echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
mark A
e b.x
set wfb
normal 'A
echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
set wfb
next
argument 3
next!
echo bufname() argidx()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
set wfb
sargument 3
echo winnr('$') bufname() &wfb
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
set wfb
argdo echo bufname() &wfb
echo winnr('$')
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
split
set wfb
argdo echo bufname() winnr()
echo winnr('$')
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
split
setlocal wfb
wincmd w
setlocal wfb
argdo echo bufname()
echo winnr('$')
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
split b.x
set wfb
windo echo winnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
badd a.x
badd b.x
set wfb
bufdo echo bufname()
echo winnr('$')
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
e a.x
set wfb
mkview! v.vim
echo filter(readfile('v.vim'), 'v:val =~ "wfb\\|winfixbuf"')
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
noautocmd argdo echo &ei
echo &ei
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
set ei=all
argdo echo &ei
set ei=
echo &ei
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
badd a.x
badd b.x
noautocmd b 2
echo &ei
b 3
echo &ei
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x e.y
split d.x
sargument 2
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x e.y
split d.x
split e.y
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x e.y
split d.x
wincmd j
sargument 2
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x e.y
split d.x
split
e e.y
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
argdo echo bufname() argidx() line('.')
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
2,3argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
3argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
argdo echo bufname() | echo 'two'
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
argdo echo &eventignore
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set ei=FileType
args a.x b.x c.x
argdo echo &eventignore
echo &ei
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
argdo normal! G
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
argdo s/l/L/
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
call setline(1, 'changed')
argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
call setline(1, 'changed')
argdo! echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set hidden
args a.x b.x c.x
call setline(1, 'changed')
argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
split
call setline(1, 'changed')
argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
argdo echo nosuch
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
try | argdo echo nosuch | catch | echo v:exception | endtry
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
argdo echo 'none'
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
argdo
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
next
argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
argdo argdelete
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
argdo bwipe
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
edit d.x
argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
au BufEnter * echo 'enter' expand('<afile>')
au BufLeave * echo 'leave' expand('<afile>')
args a.x b.x
argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
silent argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
argdo set ft=foo
echo map(['a.x', 'b.x', 'c.x'], {_, b -> getbufvar(b, '&ft')})
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
argdo if bufname() == 'b.x' | throw 'stop' | endif
echo 'after'
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
argdo echo getpos("''")
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
arglocal a.x b.x
argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
$argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
.argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
argdo! edit d.x
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
badd a.x
badd b.x
badd c.x
bufdo echo bufnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
badd a.x
badd b.x
badd c.x
2,3bufdo echo bufnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
badd a.x
badd b.x
badd c.x
3bufdo echo bufnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
badd a.x
badd b.x
badd c.x
call setbufvar('b.x', '&buflisted', 0)
bufdo echo bufnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
badd a.x
badd b.x
badd c.x
call setbufvar('a.x', '&buflisted', 0)
2,2bufdo echo bufnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
badd a.x
badd b.x
badd c.x
call setline(1, 'changed')
bufdo echo bufnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
badd a.x
badd b.x
badd c.x
call setline(1, 'changed')
bufdo! echo bufnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
badd a.x
badd b.x
badd c.x
bufdo bwipe
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
badd a.x
badd b.x
badd c.x
bufdo echo &ei
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
badd a.x
badd b.x
badd c.x
bufdo normal! G
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
badd a.x
badd b.x
badd c.x
bufdo if bufnr() == 2 | bwipe 3 | endif | echo bufnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
badd c.x
bufdo echo bufnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
bufdo echo bufnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
split b.x
vsplit c.x
windo echo winnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
split b.x
vsplit c.x
2windo echo winnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
split b.x
vsplit c.x
2,3windo echo winnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
split b.x
vsplit c.x
windo close
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
split b.x
vsplit c.x
windo if winnr() == 1 | split | endif | echo winnr() winnr('$')
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
split b.x
windo normal! G
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
split b.x
windo echo &ei
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
split b.x
call setline(1, 'changed')
windo echo winnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
let w = nvim_open_win(bufadd('b.x'), 0, {'relative': 'editor', 'row': 1, 'col': 1, 'width': 10, 'height': 2})
windo echo winnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
let w = nvim_open_win(bufadd('b.x'), 0, {'relative': 'editor', 'row': 1, 'col': 1, 'width': 10, 'height': 2, 'focusable': 0})
windo echo winnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
let w = nvim_open_win(bufadd('b.x'), 0, {'relative': 'editor', 'row': 1, 'col': 1, 'width': 10, 'height': 2, 'hide': 1})
windo echo winnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
au WinEnter * echo 'winenter' winnr()
edit a.x
split b.x
windo echo winnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
tabdo echo 'tab' tabpagenr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
2tabdo echo 'tab' tabpagenr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x a.x ./a.x c.x b.x
argdedupe
args
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x a.x c.x
last
argdedupe
echo argidx() argv()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x a.x c.x
3argument
argdedupe
echo argidx() argv()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x a.x c.x
argdedupe | echo argc()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
argdedupe x
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
argdedupe
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
sargument 2
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
2sargument
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
2snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
snext d.x e.y
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
last
sNext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
last
sprevious
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
last
srewind
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
sfirst
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
slast
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
call setline(1, 'changed')
snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
slast
snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x
snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
vertical snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
sall
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
2all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
all 2
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
next
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
split d.x
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
vsplit
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
split c.x
split b.x
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
split e.y
call setline(1, 'changed')
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
split e.y
call setline(1, 'changed')
all!
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set hidden
args a.x b.x c.x
split e.y
call setline(1, 'changed')
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
edit e.y
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
call setline(1, 'changed')
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x d.x e.y
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set lines=10
args a.x b.x c.x d.x e.y
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set lines=10 winheight=3
args a.x b.x c.x d.x e.y
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
set noequalalways
args a.x b.x c.x
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
au BufEnter * echo 'enter' expand('<afile>')
au WinEnter * echo 'winenter' winnr()
au BufLeave * echo 'leave' expand('<afile>')
args a.x b.x c.x
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
split b.x
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
split b.x
wincmd j
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
let w = nvim_open_win(bufadd('b.x'), 0, {'relative': 'editor', 'row': 1, 'col': 1, 'width': 10, 'height': 2})
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
arglocal a.x b.x
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x
all
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
call setbufvar('b.x', '&buflisted', 1)
ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
call setbufvar('b.x', '&buflisted', 1)
sball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
badd c.x
ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
set hidden
edit b.x
edit c.x
ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
split b.x
vsplit c.x
ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
split b.x
ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
split
ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
call setline(1, 'changed')
ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
call setline(1, 'changed')
split c.x
ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
call setline(1, 'changed')
split c.x
set nohidden
ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
call setbufvar('b.x', '&buflisted', 1)
2ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
badd c.x
2ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
badd c.x
ball 2
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
badd c.x
1,2ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
badd c.x
ball!
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
badd c.x
ball x
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
call setbufvar('b.x', '&buflisted', 0)
ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
split b.x
split c.x
ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
split b.x
split c.x
2ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
split b.x
split c.x
call setline(1, 'chg')
2ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
split b.x
split c.x
call setline(1, 'chg')
set nohidden
2ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
let w = nvim_open_win(bufadd('d.x'), 0, {'relative': 'editor', 'row': 1, 'col': 1, 'width': 10, 'height': 2})
ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
badd c.x
tab ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
badd c.x
2tab ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
badd c.x
sball +1
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
badd c.x
ball +1
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
au WinEnter * echo 'winenter' winnr()
au BufEnter * echo 'bufenter' bufname()
au WinLeave * echo 'winleave' winnr()
au BufLeave * echo 'bufleave' bufname()
ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
call setline(1, 'chg')
split b.x
call setline(1, 'bchg')
ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
edit b.x
badd c.x
call setbufvar('a.x', '&buflisted', 1)
ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
tabnew
tabnew b.x
ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
tabnew b.x
tab ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
call setbufvar('b.x', '&buflisted', 1)
sball 1
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
call setbufvar('b.x', '&buflisted', 1)
0ball
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
edit a.x
badd b.x
call setbufvar('b.x', '&buflisted', 1)
ball 'x'
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y a.x
%windo echo winnr()
sargument 1
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y a.x d.x b.x
split d.x
arglocal a.x c.x
argdo echo bufname() argidx()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x d.x b.x e.y a.x
split d.x
next
argdedupe
snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x a.x b.x c.x d.x
sall
sfirst
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y a.x d.x a.x
call setline(1, 'changed')
set nobuflisted
argdo! echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x e.y a.x d.x
call setline(1, 'changed')
edit e.y
sall
windo echo winnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x a.x a.x c.x e.y
last
3sargument
$bufdo echo bufnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y b.x d.x a.x a.x
arglocal a.x c.x
snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x e.y c.x
arglocal a.x c.x
2sargument
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x a.x c.x e.y d.x
argdedupe
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x e.y b.x
vsplit
sfirst
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x c.x
set nobuflisted
vsplit
bufdo echo bufnr()
1all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x c.x a.x a.x
last
split d.x
sargument 1
sNext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x d.x b.x c.x e.y
4all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x c.x b.x a.x
sall
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x e.y
sfirst
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x
snext
sargument 2
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y d.x a.x
arglocal a.x c.x
3windo echo winnr()
3all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x c.x a.x a.x
edit e.y
badd e.y
argdo! echo bufname()
2sargument
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x a.x
last
vsplit
sall
%bufdo echo bufnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y a.x c.x a.x b.x
bufdo echo bufnr()
4sargument
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y a.x
edit e.y
bufdo echo bufnr()
bufdo normal! G
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x
snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x d.x
snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y c.x a.x d.x
edit e.y
2,4argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x
set nobuflisted
sargument 4
bufdo normal! G
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x c.x b.x e.y
set nobuflisted
next
$windo echo winnr()
all!
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x
windo normal! G
sall
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x
bufdo echo bufnr()
argdo echo bufname() argidx()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x a.x
last
sall
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x a.x b.x
windo echo winnr() bufname()
sall
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x
arglocal a.x c.x
vsplit
$argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y a.x b.x
4argdo echo bufname()
sNext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y c.x d.x a.x
slast
argdo normal! j
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x
edit e.y
arglocal a.x c.x
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y d.x b.x c.x
sfirst
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y d.x b.x
argdedupe
bufdo normal! G
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x a.x
sall
3sargument
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x d.x a.x
snext
slast
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x c.x d.x e.y
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x
badd e.y
set nobuflisted
snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x c.x d.x a.x
next
split d.x
snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x
vsplit
argdo echo bufname() argidx()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y d.x
set nobuflisted
sall
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y b.x
vsplit
all!
windo echo winnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x b.x c.x a.x a.x
argdo! echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x e.y a.x b.x d.x
edit e.y
all!
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y d.x c.x
badd e.y
arglocal a.x c.x
sargument 1
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x e.y b.x d.x c.x
set nobuflisted
vsplit
$windo echo winnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y a.x d.x
call setline(1, 'changed')
set nobuflisted
windo normal! G
snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x d.x
set hidden
snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x b.x d.x e.y a.x
bufdo echo bufnr()
argdo! echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x e.y c.x
3,5windo echo winnr()
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x
last
badd e.y
$argdo echo bufname()
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y b.x d.x
call setline(1, 'changed')
set hidden
argdedupe
argdo echo bufname() argidx()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x c.x a.x a.x b.x
argdo normal! j
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y c.x
last
all!
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x b.x a.x
split d.x
badd e.y
sargument 1
windo echo winnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x
split d.x
bufdo normal! G
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x a.x a.x e.y
set hidden
sNext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x a.x e.y d.x
last
2all
windo echo winnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x
argdo normal! j
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x d.x a.x
set hidden
$argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x c.x b.x a.x a.x
vsplit
1argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x d.x a.x
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x d.x
edit e.y
argdedupe
windo echo winnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x e.y a.x
last
snext
bufdo normal! G
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x
snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x
last
3,3argdo echo bufname()
sNext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x a.x
argdo! echo bufname()
%argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x b.x a.x
sfirst
sfirst
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y d.x a.x a.x
next
last
3windo echo winnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x e.y c.x
argdo! echo bufname()
1all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x a.x e.y b.x
set nobuflisted
1all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y a.x d.x
next
argdo! echo bufname()
sfirst
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y c.x b.x a.x
set nobuflisted
edit e.y
sNext
windo echo winnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x
badd e.y
snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x a.x c.x d.x e.y
sfirst
windo normal! G
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y d.x
argdedupe
argdedupe
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x c.x b.x a.x
vsplit
sargument 2
bufdo normal! G
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y a.x d.x a.x b.x
3sargument
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x
set nobuflisted
edit e.y
snext
3,4bufdo echo bufnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x e.y b.x c.x a.x
badd e.y
$argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x a.x c.x
badd e.y
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x a.x d.x b.x
next
snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x
edit e.y
sfirst
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x d.x c.x
edit e.y
sargument 2
bufdo echo bufnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x a.x
sargument 2
snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x e.y b.x c.x d.x
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x d.x a.x
sall
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x a.x a.x c.x b.x
windo echo winnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x d.x a.x b.x a.x
edit e.y
next
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y
next
vsplit
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x b.x
windo normal! G
sfirst
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x c.x
next
slast
argdedupe
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x e.y a.x
arglocal a.x c.x
next
sfirst
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x
arglocal a.x c.x
bufdo echo bufnr()
argdedupe
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x
set nobuflisted
$windo echo winnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y c.x d.x b.x a.x
all
sfirst
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x a.x c.x b.x
$argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x a.x e.y
edit e.y
all!
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x
bufdo echo bufnr()
sfirst
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x c.x b.x
vsplit
call setline(1, 'changed')
4sargument
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x b.x a.x d.x
1windo echo winnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x e.y a.x b.x
vsplit
last
bufdo echo bufnr()
all!
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y a.x a.x c.x b.x
badd e.y
$bufdo echo bufnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x c.x
vsplit
sargument 2
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y
argdo echo bufname() argidx()
sargument 1
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x d.x a.x b.x c.x
edit e.y
%argdo echo bufname()
windo normal! G
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x
argdo normal! j
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x b.x e.y
2all
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y
call setline(1, 'changed')
sNext
sfirst
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x c.x
last
argdo normal! j
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x
bufdo echo bufnr()
argdedupe
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x d.x c.x b.x
badd e.y
split d.x
bufdo echo bufnr()
4bufdo echo bufnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x
sargument 1
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x b.x e.y a.x a.x
4sargument
argdedupe
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x a.x c.x d.x
argdo normal! j
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y
$windo echo winnr()
sNext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y
call setline(1, 'changed')
%argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x a.x e.y a.x c.x
set nobuflisted
2sargument
sfirst
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y b.x d.x c.x
split d.x
all
argdo! echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x b.x a.x
vsplit
sNext
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x a.x
last
arglocal a.x c.x
argdo normal! j
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y d.x
set nobuflisted
bufdo echo bufnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x
call setline(1, 'changed')
set nobuflisted
$bufdo echo bufnr()
%bufdo echo bufnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x d.x c.x
set hidden
split d.x
2sargument
sall
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x d.x
sNext
argdo echo bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x a.x a.x
sfirst
sargument 4
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x e.y c.x d.x a.x
split d.x
argdedupe
3sargument
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x d.x c.x e.y a.x
vsplit
windo echo winnr() bufname()
slast
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x e.y
split d.x
snext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args b.x a.x e.y c.x
last
argdo normal! j
sNext
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y
argdo normal! j
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x e.y d.x a.x b.x
arglocal a.x c.x
badd e.y
slast
argdo echo bufname() argidx()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x e.y a.x a.x
arglocal a.x c.x
last
snext
argdo normal! j
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x a.x e.y d.x b.x
edit e.y
slast
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y
edit e.y
2,3windo echo winnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y b.x
call setline(1, 'changed')
all
windo normal! G
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args c.x d.x
vsplit
arglocal a.x c.x
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x b.x c.x d.x
badd e.y
vsplit
slast
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x
vsplit
split d.x
sfirst
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x d.x
set nobuflisted
windo echo winnr() bufname()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x e.y d.x a.x c.x
bufdo echo bufnr()
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x b.x a.x
next
argdo echo bufname() argidx()
all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x a.x b.x e.y c.x
argdedupe
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args e.y c.x a.x b.x
split d.x
sall
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x e.y a.x b.x a.x
4all
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args a.x d.x b.x
last
next
windo echo winnr() bufname()
sall
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
"---
for f in ["a.x", "b.x", "c.x", "d.x", "e.y"] | call writefile(["l1 " . f, "l2", "l3"], f) | endfor
args d.x e.y c.x b.x a.x
argdedupe
echo winnr() winnr('$') map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), winheight(w), winwidth(w)]}) argidx() argc() argv() bufname() line('.')
echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]}) getjumplist()[1]
echo execute('ls')
