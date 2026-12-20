for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
echo &scb &crb &sbo &g:scb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set scb crb
split
echo &scb &crb
wincmd w
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
setlocal scb
split
echo &scb &g:scb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set sbo=
echo &sbo
set sbo=ver,hor,jump
echo &sbo
set sbo=foo
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set sbo=ver,ver
echo &sbo
set sbo+=hor
echo &sbo
set sbo-=ver
echo &sbo
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set sbo=
set sbo+=jump
echo &sbo
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set sbo=VER
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
exe "normal! 10\<C-E>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
normal! 30G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
normal! G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
normal! Gzt
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
normal! G
normal! gg
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
exe "normal! \<C-F>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
exe "normal! 3\<C-F>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
exe "normal! \<C-D>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
normal! 50Gzz
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
normal! 50Gzt
exe "normal! \<C-Y>\<C-Y>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
wincmd w
normal! 40G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
wincmd w
normal! G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
wincmd w
normal! G
normal! gg
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set scb
normal! 40G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set scb
wincmd w
normal! 40G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
exe "normal! 10\<C-E>"
wincmd w
exe "normal! 5\<C-E>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
windo set scrollbind
normal! 25G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
windo set scrollbind
normal! G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set scb
wincmd w
set scb
normal! 20G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
windo set scrollbind
wincmd j
set noscb
wincmd k
normal! 20G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
exe "normal! 10\<C-E>5\<C-E>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
exe "normal! 10\<C-E>"
exe "normal! 5\<C-Y>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
40
echo line('w0')
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
40
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
call cursor(40, 1)
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
call winrestview({'topline': 30})
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=
windo set scrollbind
normal! 40G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=hor
windo set scrollbind
normal! 40G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,hor
windo set scrollbind
normal! 40G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,hor
windo set scrollbind
normal! 22G$
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,hor
windo set scrollbind
normal! 22G30zl
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,hor
windo set scrollbind
normal! 22G30zl
normal! 10zh
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=hor
windo set scrollbind
normal! 22G30zl
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver
windo set scrollbind
normal! 22G30zl
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,hor
windo set scrollbind
normal! zL
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,jump
windo set scrollbind
normal! 40G
wincmd w
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,jump
set scb
normal! 40G
wincmd w
set scb
normal! l
wincmd w
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver
set scb
normal! 40G
wincmd w
set scb
normal! l
wincmd w
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,jump
set scb
normal! 70G
wincmd w
set scb
normal! l
wincmd w
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,jump
set scb
normal! 90G
wincmd w
set scb
wincmd w
normal! l
wincmd w
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
windo set scrollbind
wincmd w
normal! 60G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
windo set scrollbind
wincmd w
normal! 60G
normal! 10G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
windo set scrollbind
wincmd w
normal! 60G
normal! gg
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
windo set scrollbind
normal! G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e d.x
vsplit a.x
windo set scrollbind
normal! G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
normal! 40G
set scb
wincmd w
set scb
normal! 10G
wincmd w
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set scb
normal! 40G
wincmd w
normal! 20G
set scb
wincmd w
exe "normal! 2\<C-E>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set scb
normal! 40G
wincmd w
set scb
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set scb
normal! 40G
wincmd w
set scb
wincmd w
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set scb
normal! 40G
wincmd w
set scb
wincmd w
syncbind
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set scb
normal! 40G
wincmd w
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
normal! 40G
wincmd w
normal! 30G
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
windo set scrollbind
wincmd w
normal! 80G
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
windo set scrollbind
set so=2
wincmd w
normal! 80G
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
normal! 40G
syncbind
echo getjumplist()[1] len(getjumplist()[0])
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
syncbind | echo 'after'
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
tab split
set scb
normal! 50G
tabprevious
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=40
e a.x
vsplit b.x
windo set scrollbind
normal! 30G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
wincmd w
10,20fold
wincmd w
normal! 30Gzt
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
10,20fold
normal! 30Gzt
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
wincmd w
10,20fold
normal! 30Gzt
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit
windo set scrollbind
normal! 40G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit
windo set scrollbind
normal! 40G
wincmd w
normal! G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
normal! 20G
e c.x
normal! 10G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
normal! 20G
e c.x
normal! 10G
normal! 15G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
exe "normal! 40GA x\<Esc>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
exe "normal! 40Go\<C-O>zt\<Esc>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
exe "normal! Gonew\<CR>more\<Esc>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
exe "normal! v40G\<Esc>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
exe "normal! Vjjj"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo normal! 30G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
windo set scrollbind
windo normal! 30G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo exe "normal! 5\<C-E>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
split
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
split c.x
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
new
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
vnew
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
sview c.x
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
split
normal! 40G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
sbuffer 1
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
set swb=split
sbuffer 1
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
args a.x b.x c.x
sargument 3
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
args a.x b.x c.x
sall
windo echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
e c.x
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
exe "normal! \<C-W>n"
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
exe "normal! \<C-W>s"
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
exe "normal! \<C-W>^"
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
pedit c.x
wincmd P
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
call writefile(['c.x:2:x'], 'err.txt')
cfile err.txt
copen
echo &scb &crb
wincmd p
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
cexpr ['c.x:2:x']
set swb=split
cfirst
echo winnr('$') &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
call writefile(['tag1	c.x	2'], 'tags')
stag tag1
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
call writefile(['tag1	c.x	2'], 'tags')
ptag tag1
wincmd P
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
call writefile(['c.x'], 'f.txt')
normal! ggOc.x
exe "normal! \<C-W>f"
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
call nvim_open_win(bufadd('c.x'), 1, {'relative': 'editor', 'row': 1, 'col': 1, 'width': 10, 'height': 3})
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
tab split
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo set cursorbind
tabnew c.x
echo &scb &crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
normal! 40G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
normal! 40G5l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
normal! 22G$
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
normal! 70G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
normal! G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
normal! 22G$
normal! j
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
normal! 22G$
normal! jj
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
normal! 22G20|
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
normal! 30G30zl
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
wincmd w
normal! 55G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
windo set cursorbind
normal! 25G3w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set crb
wincmd j
set crb
normal! 25G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set crb
normal! 25G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
windo set scrollbind
normal! 40G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
windo set scrollbind
normal! 40G
wincmd w
normal! 10G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
windo set scrollbind
normal! G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
windo set cursorbind
wincmd w
normal! 40G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
windo set cursorbind
wincmd w
normal! 3G$
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
exe "normal! 40GA x\<Esc>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
exe "normal! 20GA\<Right>\<Esc>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
exe "normal! 40Gv5j\<Esc>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
40
echo getcurpos(win_getid(2))[1]
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
40
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
windo normal! 30G
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
normal! 40G
wincmd w
normal! k
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit
enew
call setline(1, ['é' . repeat('x', 20), 'b', 'c'])
windo set cursorbind
wincmd w
normal! 1G5l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit
enew
call setline(1, ['日本語の文', 'b', 'c'])
windo set cursorbind
wincmd w
normal! 1G4l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit
enew
call setline(1, ['	x', 'b', 'c'])
windo set cursorbind
wincmd w
normal! 1G3l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
tab split
normal! 50G
tabprevious
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo setlocal scb crb
windo echo &l:scb &l:crb
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set scb
normal! 40G
wincmd w
let &scb = 1
wincmd w
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set scb
normal! 40G
wincmd w
let &l:scb = 1
normal! 3j
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set scb
normal! 40G
call setwinvar(1, '&scb', 1)
normal! 5j
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set scb
normal! 40G
call win_execute(win_getid(1), 'set scb')
normal! 5j
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
windo call winrestview({'topline': 20})
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
windo set scrollbind
windo call winrestview({'topline': 10 * winnr()})
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,jump
windo set scrollbind
normal! 40G
wincmd w
e c.x
normal! 10G
wincmd w
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,jump
windo set scrollbind
wincmd w
e c.x
normal! 20G
set scb
wincmd w
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,jump
windo set scrollbind
wincmd w
enew
set scb
wincmd w
normal! 30G
wincmd w
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
normal! 40G
set lines=15
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
normal! 40G
wincmd w
set lines=12
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
e a.x
view b.x
echo &ro bufname()
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
e a.x
view
echo &ro bufname()
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
e a.x
split
view
echo &ro bufname()
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
e a.x
sview b.x
echo &ro bufname() winnr('$')
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
e a.x
split b.x
wincmd w
view b.x
echo &ro bufname()
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
e a.x
view b.x
e c.x
echo &ro
b b.x
echo &ro
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
e a.x
call setline(1, 'x')
view b.x
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
e a.x
call setline(1, 'x')
view! b.x
echo &ro bufname()
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
e a.x
3sview b.x
echo winheight(0) &ro
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
vie a.x
echo &ro
sv b.x
echo &ro winnr('$')
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
e a.x
view +5 b.x
echo line('.') &ro
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
e a.x
e b.x
exe "normal! \<C-W>^"
echo winnr('$') bufname() bufname('#')
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
exe "normal! \<C-W>^"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
e a.x
exe "normal! 99\<C-W>^"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
e a.x
e b.x
e c.x
exe "normal! 1\<C-W>^"
echo winnr('$') bufname()
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
e a.x
e b.x
exe "normal! \<C-W>\<C-^>"
echo winnr('$') bufname()
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
e a.x
e b.x
exe "normal! \<C-W>^"
echo getjumplist()[1] len(getjumplist()[0])
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
call winrestview({'topline': 30})
echo getwininfo(win_getid(2))[0].topline
normal! j
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
windo set ve=all
normal! 1G5l
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
windo set ve=all
normal! 1G5l
echo getcurpos(win_getid(1))[1:5] getcurpos(win_getid(2))[1:5]
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
windo set ve=all
normal! 1G$
normal! l
echo map(range(1, winnr('$')), {_, w -> getcurpos(win_getid(w))[1:5]})
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit
enew
call setline(1, ['abc', 'abcdefghij', 'x'])
windo set cursorbind ve=all
wincmd w
call setpos('.', [0,1,4,2])
normal! l
echo map(range(1, winnr('$')), {_, w -> getcurpos(win_getid(w))[1:4]})
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit
enew
call setline(1, ['a	b', 'a日b', 'x'])
windo set cursorbind ve=all
wincmd w
call setpos('.', [0,1,2,1])
normal! l
echo map(range(1, winnr('$')), {_, w -> [getcurpos(win_getid(w))[1:4], winsaveview(win_getid(w)).coladd]})
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit
enew
call setline(1, ['abc', 'a日b', 'x'])
windo set cursorbind ve=all
wincmd w
call setpos('.', [0,1,4,2])
normal! l
echo map(range(1, winnr('$')), {_, w -> getcurpos(win_getid(w))[1:4]})
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
windo set ve=all
normal! 1G5l
wincmd w
normal! 1G5l
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
windo set ve=onemore
normal! 1G$
normal! l
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
windo set cursorbind
exe "normal! 10zl"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
wincmd w
set sbo=hor,jump
exe "normal! 56j"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
windo set scrollbind
wincmd w
set crb
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
set sbo=ver
set scb
windo set cursorbind
exe "normal! zh"
exe "normal! gg"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
windo set cursorbind
set scb
set sbo=ver
set sbo=hor,jump
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set sbo=ver,hor
exe "normal! L"
exe "normal! w"
exe "normal! $"
exe "normal! 5\<C-Y>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set sbo=ver
set crb
set sbo=ver,hor
windo set cursorbind
syncbind
exe "normal! \<C-B>"
exe "normal! 48j"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set sbo=hor,jump
exe "normal! e"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set crb
set so=0
exe "normal! \<C-W>p"
exe "normal! 0"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set so=3
set sbo=ver,hor
set sbo=hor,jump
exe "normal! e"
exe "normal! \<C-W>w"
exe "normal! $"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set scb
set sbo=hor,jump
set sbo=ver,hor
windo set cursorbind
exe "normal! 63k"
exe "normal! 45k"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=hor,jump
set scb
windo set scrollbind
exe "normal! \<C-U>"
exe "normal! 5G"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set scb
syncbind
exe "normal! gg"
wincmd w
exe "normal! zb"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set crb
windo set cursorbind
exe "normal! H"
exe "normal! zz"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set scb
exe "normal! 25k"
exe "normal! 66G"
exe "normal! e"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set scb
set sbo=ver
syncbind
exe "normal! 10zl"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set so=0
set sbo=hor,jump
exe "normal! 10\<C-E>"
exe "normal! zz"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
windo set cursorbind
exe "normal! 5\<C-Y>"
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
set crb
set sbo=ver
wincmd w
exe "normal! 5\<C-Y>"
exe "normal! w"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set sbo=ver
exe "normal! G"
exe "normal! 76k"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
wincmd w
set sbo=ver
windo set cursorbind
set sbo=hor,jump
syncbind
exe "normal! 37j"
syncbind
exe "normal! zz"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set sbo=ver
windo set scrollbind
windo set cursorbind
exe "normal! 0"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
wincmd w
set scb
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
windo set cursorbind
set sbo=ver,hor
exe "normal! zz"
exe "normal! e"
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set scb
set sbo=ver
wincmd w
exe "normal! \<C-D>"
exe "normal! e"
exe "normal! 10j"
exe "normal! gg"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,hor
windo set cursorbind
wincmd w
exe "normal! \<C-B>"
exe "normal! 10\<C-E>"
exe "normal! \<C-F>"
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
set sbo=ver
wincmd w
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
wincmd w
set sbo=ver
exe "normal! 0"
exe "normal! M"
exe "normal! G"
exe "normal! 10\<C-E>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set sbo=hor,jump
set sbo=ver
set sbo=ver,hor
syncbind
exe "normal! e"
wincmd w
exe "normal! e"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
windo set cursorbind
set crb
windo set scrollbind
wincmd w
exe "normal! 12G"
exe "normal! 10zl"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set sbo=ver
windo set cursorbind
exe "normal! zz"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set sbo=ver,hor
wincmd w
exe "normal! 10\<C-E>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
windo set cursorbind
exe "normal! 10\<C-E>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,hor
set sbo=hor,jump
set so=0
wincmd w
exe "normal! zz"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set crb
set so=3
exe "normal! M"
exe "normal! e"
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set so=0
set scb
exe "normal! e"
exe "normal! \<C-W>w"
exe "normal! zt"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
windo set scrollbind
exe "normal! L"
exe "normal! 0"
exe "normal! 0"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,hor
set crb
windo set cursorbind
windo set scrollbind
exe "normal! 74k"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,hor
exe "normal! \<C-D>"
exe "normal! 51G"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set so=3
wincmd w
exe "normal! \<C-U>"
exe "normal! H"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set sbo=ver,hor
set sbo=hor,jump
exe "normal! M"
exe "normal! e"
exe "normal! H"
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set crb
set so=0
windo set scrollbind
exe "normal! zt"
exe "normal! M"
exe "normal! e"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set crb
set so=3
windo set cursorbind
windo set scrollbind
exe "normal! \<C-W>w"
exe "normal! 82j"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set so=0
set crb
set scb
windo set cursorbind
exe "normal! H"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set crb
exe "normal! gg"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set crb
set sbo=ver,hor
set sbo=hor,jump
wincmd w
exe "normal! \<C-B>"
exe "normal! 16k"
exe "normal! 32G"
exe "normal! 0"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set so=3
set scb
set so=0
set sbo=ver,hor
exe "normal! G"
exe "normal! 0"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set so=3
windo set cursorbind
set sbo=hor,jump
exe "normal! zh"
exe "normal! \<C-W>p"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
windo set cursorbind
wincmd w
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set crb
wincmd w
set sbo=ver,hor
exe "normal! L"
exe "normal! zz"
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
windo set cursorbind
set so=0
set sbo=ver
exe "normal! L"
exe "normal! H"
exe "normal! 0"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set sbo=hor,jump
set so=0
exe "normal! M"
exe "normal! 10zl"
exe "normal! G"
exe "normal! L"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set sbo=ver,hor
wincmd w
set sbo=hor,jump
set so=3
exe "normal! H"
exe "normal! 81k"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
windo set cursorbind
set crb
wincmd w
set sbo=ver
exe "normal! 53G"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set sbo=hor,jump
windo set cursorbind
wincmd w
exe "normal! 66G"
syncbind
exe "normal! \<C-F>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set scb
set crb
set so=0
set sbo=ver,hor
exe "normal! M"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set so=0
windo set scrollbind
exe "normal! 9G"
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set so=0
set so=3
set scb
wincmd w
exe "normal! M"
exe "normal! e"
exe "normal! 23j"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set so=3
set sbo=ver,hor
windo set scrollbind
exe "normal! M"
exe "normal! 10\<C-E>"
exe "normal! 32k"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
wincmd w
set crb
exe "normal! \<C-W>w"
exe "normal! 59G"
exe "normal! \<C-D>"
exe "normal! 10zl"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
windo set scrollbind
wincmd w
set so=3
set sbo=ver,hor
syncbind
exe "normal! zz"
exe "normal! \<C-U>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
exe "normal! $"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
windo set cursorbind
wincmd w
set crb
exe "normal! gg"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set crb
windo set scrollbind
set so=0
set sbo=ver
exe "normal! w"
exe "normal! M"
exe "normal! w"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set scb
exe "normal! zh"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
windo set scrollbind
set sbo=ver
set crb
exe "normal! 10\<C-E>"
exe "normal! L"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
set crb
wincmd w
windo set scrollbind
exe "normal! 5\<C-Y>"
syncbind
exe "normal! 5\<C-Y>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
wincmd w
windo set scrollbind
set scb
set so=0
exe "normal! L"
exe "normal! 43j"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
windo set scrollbind
set so=3
set scb
exe "normal! e"
exe "normal! $"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set so=0
windo set scrollbind
set sbo=ver
set sbo=ver,hor
exe "normal! \<C-W>w"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set crb
wincmd w
set so=3
exe "normal! 6k"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set so=0
exe "normal! \<C-B>"
syncbind
exe "normal! 10zl"
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set scb
set so=0
windo set cursorbind
set so=3
exe "normal! \<C-F>"
syncbind
exe "normal! \<C-W>w"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
windo set cursorbind
set sbo=ver
exe "normal! zt"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set so=0
set so=3
exe "normal! zz"
exe "normal! w"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=hor,jump
set so=0
exe "normal! zt"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set sbo=ver
set so=0
set sbo=ver,hor
exe "normal! \<C-D>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
exe "normal! zz"
exe "normal! \<C-W>w"
exe "normal! $"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set sbo=ver,hor
set so=3
wincmd w
exe "normal! zh"
exe "normal! \<C-W>w"
exe "normal! \<C-F>"
exe "normal! \<C-D>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
windo set scrollbind
set sbo=ver,hor
set so=0
exe "normal! 10zl"
exe "normal! 0"
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
windo set scrollbind
set crb
wincmd w
exe "normal! \<C-W>w"
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
wincmd w
windo set scrollbind
windo set cursorbind
exe "normal! $"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
exe "normal! 3k"
exe "normal! zh"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set so=3
set sbo=hor,jump
exe "normal! L"
exe "normal! G"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver
windo set scrollbind
set scb
exe "normal! zh"
exe "normal! $"
exe "normal! 5\<C-Y>"
exe "normal! 10zl"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set scb
set so=0
wincmd w
exe "normal! \<C-W>w"
exe "normal! 0"
exe "normal! 0"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set so=3
windo set cursorbind
set sbo=hor,jump
set crb
exe "normal! w"
exe "normal! \<C-U>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set so=3
set scb
set sbo=ver,hor
windo set scrollbind
exe "normal! L"
syncbind
syncbind
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
set sbo=hor,jump
set so=3
set sbo=ver
exe "normal! zh"
exe "normal! \<C-B>"
exe "normal! 19k"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
set sbo=ver,hor
exe "normal! zt"
exe "normal! $"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set sbo=ver
set sbo=ver,hor
set sbo=hor,jump
exe "normal! zh"
exe "normal! \<C-F>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set crb
windo set scrollbind
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
wincmd w
set sbo=ver
set crb
set so=0
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set so=0
set sbo=ver
syncbind
exe "normal! \<C-B>"
exe "normal! L"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set crb
set sbo=hor,jump
set scb
exe "normal! \<C-F>"
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set so=0
set sbo=hor,jump
set sbo=ver
exe "normal! zh"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set so=3
windo set scrollbind
set crb
windo set cursorbind
exe "normal! 0"
exe "normal! H"
exe "normal! \<C-W>p"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
wincmd w
set scb
set sbo=ver,hor
set sbo=hor,jump
syncbind
exe "normal! zt"
exe "normal! 35G"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set crb
set so=3
windo set cursorbind
wincmd w
exe "normal! e"
exe "normal! e"
wincmd w
exe "normal! 62G"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set sbo=hor,jump
windo set scrollbind
set so=3
exe "normal! gg"
wincmd w
exe "normal! \<C-W>w"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set scb
set so=0
exe "normal! \<C-D>"
exe "normal! G"
exe "normal! zh"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set crb
windo set cursorbind
syncbind
exe "normal! M"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
windo set scrollbind
exe "normal! L"
exe "normal! 10\<C-E>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
wincmd w
windo set scrollbind
exe "normal! zz"
exe "normal! $"
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set crb
wincmd w
windo set cursorbind
exe "normal! 5\<C-Y>"
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,hor
windo set scrollbind
windo set cursorbind
exe "normal! \<C-F>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
windo set scrollbind
wincmd w
set sbo=ver,hor
syncbind
exe "normal! \<C-B>"
exe "normal! H"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
wincmd w
set so=0
set sbo=hor,jump
windo set cursorbind
exe "normal! 39j"
exe "normal! H"
exe "normal! 5\<C-Y>"
exe "normal! \<C-U>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
windo set cursorbind
set so=0
set scb
set crb
exe "normal! 61G"
wincmd w
exe "normal! \<C-W>w"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set so=0
set so=3
set scb
exe "normal! \<C-D>"
syncbind
exe "normal! L"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set sbo=ver,hor
windo set cursorbind
set crb
exe "normal! 57j"
exe "normal! e"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set so=3
set scb
set so=0
exe "normal! 0"
exe "normal! \<C-W>p"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set sbo=ver,hor
set sbo=ver
set so=0
syncbind
exe "normal! 5\<C-Y>"
exe "normal! 10\<C-E>"
exe "normal! w"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set so=3
set sbo=ver,hor
set sbo=hor,jump
exe "normal! e"
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
wincmd w
set scb
exe "normal! \<C-W>w"
exe "normal! H"
exe "normal! 49k"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set sbo=ver,hor
set sbo=hor,jump
windo set scrollbind
syncbind
exe "normal! $"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
wincmd w
set scb
set sbo=hor,jump
exe "normal! \<C-U>"
exe "normal! \<C-B>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
windo set scrollbind
set sbo=hor,jump
set so=0
exe "normal! \<C-W>p"
exe "normal! G"
exe "normal! 0"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set crb
set so=3
set scb
exe "normal! 10\<C-E>"
syncbind
wincmd w
exe "normal! L"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set crb
set so=0
exe "normal! 10\<C-E>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set so=0
set sbo=ver
exe "normal! gg"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set sbo=ver,hor
windo set scrollbind
exe "normal! 0"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set so=3
set scb
windo set scrollbind
set sbo=hor,jump
exe "normal! $"
exe "normal! M"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver
set sbo=hor,jump
exe "normal! 5\<C-Y>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=hor,jump
exe "normal! gg"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=hor,jump
windo set cursorbind
set sbo=ver
exe "normal! 0"
exe "normal! H"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set sbo=ver
set so=3
exe "normal! 47G"
exe "normal! 73G"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set so=3
wincmd w
exe "normal! \<C-D>"
exe "normal! zb"
exe "normal! 10zl"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
windo set cursorbind
windo set scrollbind
syncbind
exe "normal! e"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set so=3
set crb
exe "normal! G"
exe "normal! \<C-F>"
exe "normal! 5\<C-Y>"
exe "normal! 54j"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set so=0
set so=3
exe "normal! 18j"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set sbo=ver
set sbo=ver,hor
exe "normal! M"
exe "normal! 0"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
set sbo=hor,jump
set scb
exe "normal! e"
wincmd w
exe "normal! 10zl"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,hor
exe "normal! H"
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
windo set scrollbind
set so=0
wincmd w
exe "normal! M"
exe "normal! 85j"
exe "normal! \<C-D>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
wincmd w
exe "normal! w"
exe "normal! 0"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set scb
set crb
windo set scrollbind
exe "normal! \<C-W>p"
exe "normal! 64G"
syncbind
exe "normal! \<C-D>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set scb
set sbo=hor,jump
windo set scrollbind
set so=0
exe "normal! \<C-B>"
exe "normal! 5\<C-Y>"
exe "normal! G"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set so=0
set sbo=ver,hor
windo set scrollbind
wincmd w
exe "normal! w"
exe "normal! 5\<C-Y>"
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
windo set cursorbind
set sbo=hor,jump
exe "normal! \<C-F>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set sbo=ver
exe "normal! zb"
exe "normal! 5\<C-Y>"
exe "normal! zh"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set so=3
set sbo=ver,hor
set crb
syncbind
exe "normal! \<C-W>p"
exe "normal! $"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set so=3
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set sbo=ver,hor
set so=0
set scb
exe "normal! zh"
syncbind
exe "normal! zz"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver,hor
set so=3
wincmd w
exe "normal! w"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set so=0
set sbo=ver
set sbo=ver,hor
exe "normal! e"
syncbind
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set sbo=ver
set so=0
windo set cursorbind
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set sbo=ver
wincmd w
set crb
exe "normal! H"
exe "normal! \<C-B>"
exe "normal! 5\<C-Y>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set so=0
wincmd w
exe "normal! zt"
wincmd w
exe "normal! zb"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver
set crb
set scb
wincmd w
exe "normal! gg"
exe "normal! w"
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
windo set scrollbind
set scb
set sbo=ver,hor
set so=3
exe "normal! e"
exe "normal! H"
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set crb
exe "normal! 5\<C-Y>"
exe "normal! \<C-F>"
exe "normal! 5\<C-Y>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set sbo=hor,jump
windo set cursorbind
exe "normal! zb"
exe "normal! H"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
windo set scrollbind
windo set cursorbind
exe "normal! zb"
exe "normal! \<C-B>"
exe "normal! L"
exe "normal! 75k"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
wincmd w
set sbo=ver
windo set scrollbind
exe "normal! e"
exe "normal! $"
exe "normal! \<C-W>w"
exe "normal! \<C-W>p"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
windo set cursorbind
set so=0
exe "normal! 78j"
exe "normal! 40G"
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=hor,jump
set sbo=ver,hor
windo set scrollbind
windo set cursorbind
exe "normal! zh"
exe "normal! H"
exe "normal! 7k"
exe "normal! zb"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
windo set cursorbind
syncbind
exe "normal! w"
exe "normal! \<C-F>"
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
set sbo=ver
exe "normal! H"
exe "normal! \<C-W>p"
exe "normal! H"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set sbo=ver
set so=3
set sbo=hor,jump
exe "normal! 30k"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
set so=3
exe "normal! e"
exe "normal! zt"
syncbind
exe "normal! zt"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set crb
set scb
exe "normal! zz"
exe "normal! e"
exe "normal! zt"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set scb
windo set cursorbind
wincmd w
set sbo=ver,hor
wincmd w
exe "normal! e"
exe "normal! 56G"
exe "normal! gg"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set crb
windo set cursorbind
exe "normal! \<C-F>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set sbo=ver
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set so=0
exe "normal! 10\<C-E>"
syncbind
exe "normal! G"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
windo set scrollbind
set crb
set so=3
exe "normal! gg"
exe "normal! 5\<C-Y>"
exe "normal! \<C-B>"
exe "normal! $"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set scrollbind
set so=3
exe "normal! \<C-B>"
exe "normal! \<C-W>w"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set crb
windo set scrollbind
set scb
set sbo=ver,hor
exe "normal! 5\<C-Y>"
syncbind
exe "normal! gg"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set scb
syncbind
exe "normal! \<C-F>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set so=0
set sbo=ver
windo set scrollbind
exe "normal! \<C-W>p"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set sbo=ver,hor
set sbo=hor,jump
set sbo=ver
syncbind
exe "normal! zh"
exe "normal! e"
wincmd w
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
set so=0
set so=3
set crb
exe "normal! zb"
exe "normal! zh"
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set crb
windo set cursorbind
set so=3
wincmd w
exe "normal! \<C-D>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set so=3
exe "normal! H"
wincmd w
exe "normal! zt"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set so=0
set sbo=ver,hor
exe "normal! \<C-D>"
exe "normal! L"
exe "normal! 5\<C-Y>"
exe "normal! G"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set so=0
set sbo=ver,hor
set so=3
exe "normal! \<C-U>"
syncbind
exe "normal! e"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
windo set cursorbind
set sbo=ver,hor
exe "normal! \<C-W>p"
exe "normal! zt"
exe "normal! G"
exe "normal! gg"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set crb
windo set scrollbind
exe "normal! $"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set so=3
set so=0
set sbo=hor,jump
wincmd w
wincmd w
exe "normal! 27G"
exe "normal! \<C-D>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set crb
exe "normal! 5\<C-Y>"
syncbind
exe "normal! M"
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set crb
set scb
windo set scrollbind
exe "normal! 0"
exe "normal! zb"
exe "normal! \<C-D>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set so=3
windo set cursorbind
set sbo=ver,hor
exe "normal! 10k"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set sbo=ver,hor
exe "normal! zz"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
windo set cursorbind
set so=3
set sbo=hor,jump
exe "normal! zt"
exe "normal! 5\<C-Y>"
exe "normal! e"
exe "normal! \<C-W>p"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set so=3
windo set cursorbind
set crb
wincmd w
syncbind
exe "normal! \<C-W>w"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set sbo=hor,jump
set crb
set so=3
set sbo=ver,hor
syncbind
exe "normal! \<C-F>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set so=3
set sbo=hor,jump
set sbo=ver,hor
windo set cursorbind
exe "normal! zh"
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set so=3
set sbo=ver,hor
exe "normal! zb"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set so=0
windo set cursorbind
exe "normal! zb"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set sbo=hor,jump
set scb
exe "normal! \<C-U>"
exe "normal! 10\<C-E>"
exe "normal! e"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set so=0
windo set scrollbind
exe "normal! \<C-B>"
exe "normal! \<C-U>"
wincmd w
exe "normal! \<C-W>w"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit d.x
set so=0
set sbo=ver
exe "normal! 0"
wincmd w
exe "normal! zt"
exe "normal! G"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set sbo=ver,hor
exe "normal! M"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set sbo=hor,jump
set so=0
set so=3
set crb
syncbind
exe "normal! \<C-B>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set sbo=hor,jump
set sbo=ver
exe "normal! $"
syncbind
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=24 columns=80
e a.x
split b.x
vsplit c.x
set sbo=hor,jump
set sbo=ver
windo set cursorbind
set crb
exe "normal! 24G"
exe "normal! 10\<C-E>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set nowrap lines=20 columns=60
e a.x
vsplit b.x
set so=0
exe "normal! zz"
exe "normal! \<C-W>w"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set sbo=hor,jump
exe "normal! 10zl"
exe "normal! \<C-U>"
exe "normal! 79k"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
"---
for [f, n] in [["a.x", 100], ["b.x", 60], ["c.x", 30], ["d.x", 5]] | call writefile(map(range(1, n), 'f . " line " . v:val . repeat(" word", v:val % 23)'), f) | endfor
set lines=20 columns=60
e a.x
vsplit c.x
set sbo=ver,hor
set crb
exe "normal! e"
exe "normal! G"
exe "normal! \<C-D>"
echo winnr() map(range(1, winnr('$')), {_, w -> [bufname(winbufnr(w)), getwininfo(win_getid(w))[0].topline, getcurpos(win_getid(w))[1:2], getwininfo(win_getid(w))[0].leftcol, getwinvar(w, '&scb'), getwinvar(w, '&crb')]})
