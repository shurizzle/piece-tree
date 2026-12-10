set lines=30 columns=100
echo &lines &columns &window winheight(0) winwidth(0) winlayout()
"---
set lines=30
echo &lines &columns &window winheight(0) winlayout()
"---
set columns=100
echo &lines &columns &window winwidth(0)
"---
set lines=1
echo &lines v:errmsg
"---
set columns=3
echo &columns v:errmsg
"---
set columns=11
echo &columns v:errmsg
"---
set columns=12
echo &columns winwidth(0)
"---
set lines=3
echo &lines winheight(0) &window
"---
set lines=2
echo &lines v:errmsg
"---
split
set lines=4
echo &lines v:errmsg winlayout()
"---
split
set lines=5
echo &lines v:errmsg winlayout() map(range(1,winnr('$')), 'winheight(v:val)')
"---
split
set lines=40
echo &lines map(range(1,winnr('$')), 'winheight(v:val)')
"---
vsplit
set columns=40
echo &columns map(range(1,winnr('$')), 'winwidth(v:val)')
"---
vsplit
set columns=120
echo &columns map(range(1,winnr('$')), 'winwidth(v:val)')
"---
set lines=2000 columns=20000
echo &lines &columns winheight(0) winwidth(0)
"---
set lines=1000
echo &lines &window
"---
set lines=40 columns=100
set lines& columns&
echo &lines &columns
"---
set lines=40
set window=5
set lines=20
echo &lines &window
"---
set window=5
set lines=40
echo &lines &window
"---
set cmdheight=3
set lines=30
echo &lines winheight(0) &cmdheight
"---
set cmdheight=3
set lines=5
echo &lines v:errmsg
"---
set lines=30 | set lines?
set columns?
"---
set lines=30 columns=90 | verbose set lines? columns?
"---
let g:n = 0 | au VimResized * let g:n += 1
set lines=30
set lines=30
set columns=90
echo g:n
"---
let g:s = [] | au VimResized * call add(g:s, [&lines, &columns])
set lines=31 columns=91
echo g:s
"---
set lines=30
rightbelow vsplit
set columns=60
echo winlayout() map(range(1,winnr('$')), 'winwidth(v:val)')
"---
call setline(1, repeat(['x'], 100))
set lines=10
normal! 50Gzt
echo winheight(0) line('w0') line('w$')
"---
set lines=10
normal! :set lines=30\<CR>
echo &lines
"---
set laststatus=2
set lines=30
echo winheight(0) &lines
"---
set laststatus=0
set lines=30
echo winheight(0) &lines
"---
set ls=3
split
set lines=20
echo map(range(1,winnr('$')), 'winheight(v:val)')
"---
echo &lines &columns &co
set co=70
echo &columns
"---
set lines=30
echo getwininfo()[0].height getwininfo()[0].width getwininfo()[0].winrow
"---
set lines=30 columns=100
echo &window &scrolljump &scroll
"---
set lines+=5
echo &lines
"---
set columns-=10
echo &columns
"---
set lines=abc
echo &lines v:errmsg
"---
set lines=-5
echo &lines v:errmsg
"---
set invlines
echo v:errmsg
"---
set lines<
echo &lines
