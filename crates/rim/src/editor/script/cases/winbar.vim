function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
setlocal winbar=L
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
setlocal winbar=L
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
setlocal winbar=L
setlocal winbar<
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
setlocal winbar=L
setglobal winbar=G2
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
setlocal winbar=L
set winbar=H
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
setlocal winbar=L
set winbar=
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
set winbar&
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
setlocal winbar&
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
let &winbar = 'A'
let &l:winbar = 'B'
let &g:winbar = 'C'
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
echo exists('+winbar') exists('&winbar') &winbar
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
setlocal winbar=L
split
echo St()
wincmd w
echo St()
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
setlocal winbar=L
vsplit
echo St()
wincmd w
echo St()
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
setlocal winbar=L
new
echo St()
wincmd w
echo St()
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
set winbar? | setlocal winbar? | setglobal winbar?
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
setlocal winbar=L
set winbar? | setlocal winbar? | setglobal winbar?
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=ok
try | set winbar=%{ | catch | echo v:exception | endtry
echo &winbar &l:winbar &g:winbar
try | let &winbar = '%{' | catch | echo v:exception | endtry
echo &winbar &l:winbar &g:winbar
try | setlocal winbar=%1%{ | catch | echo v:exception | endtry
echo &winbar &l:winbar &g:winbar
try | set winbar=%999999999999 | catch | echo v:exception | endtry
echo &winbar
set winbar=%!echo 'x'
echo &winbar
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
split
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
split
split
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
vsplit
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
vsplit
split
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
split
set winbar=
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
split
wincmd j
setlocal winbar=
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
split
wincmd j
setlocal winbar=L
echo St()
wincmd k
set winbar=
echo St()
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
split
resize 5
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
split
resize 3
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
split
resize 1
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
split
wincmd j
resize 1
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
split
wincmd j
setlocal winbar=L
wincmd =
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set noequalalways | set winbar=G | split | setlocal winbar=L | wincmd j | setlocal winbar=
echo St()
wincmd =
echo St()
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
set laststatus=0
split
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
set laststatus=2
split
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
set cmdheight=3
split
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
set cmdheight=0
split
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
split
set winfixheight
split
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
split
only
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
split
wincmd j
close
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar= | set equalalways | split | split | split | split | split | split | split | split | split | split | split
try | set winbar=test | catch | echo v:exception | endtry
echo St()
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar= | split | split | split | split | split | split | split | split | split | split | split
try | set winbar=test | catch | echo v:exception | endtry
echo St()
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G | split | split | split | split | split | split | split | split | split | split
try | split | catch | echo v:exception | endtry
echo St() v:errmsg
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar= | set winheight=1 | split | split | split | split | split | split
try | set winbar=test | catch | echo v:exception | endtry
echo St()
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 7, 'width': 30})
echo getwininfo(w)[0].height getwininfo(w)[0].winbar nvim_win_get_config(w).height
call win_execute(w, 'setlocal winbar=bar')
echo getwininfo(w)[0].height getwininfo(w)[0].winbar nvim_win_get_config(w).height &l:winbar
call win_execute(w, 'setlocal winbar=')
echo getwininfo(w)[0].height getwininfo(w)[0].winbar nvim_win_get_config(w).height
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 1, 'width': 30})
try | call win_execute(w, 'setlocal winbar=bar') | catch | echo v:exception | endtry
echo getwininfo(w)[0].height getwininfo(w)[0].winbar v:errmsg
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo St()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 2, 'width': 30})
call win_execute(w, 'setlocal winbar=bar')
echo getwininfo(w)[0].height getwininfo(w)[0].winbar nvim_win_get_height(w)
call win_execute(w, 'setlocal winbar=')
echo getwininfo(w)[0].height getwininfo(w)[0].winbar nvim_win_get_height(w)
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
setlocal winbar=L
let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 30})
echo &winbar &l:winbar &g:winbar getwininfo(w)[0].winbar getwininfo(w)[0].height
call win_execute(w, 'echo &winbar &l:winbar &g:winbar')
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 30})
call win_execute(w, 'setlocal winbar=B')
call nvim_win_set_config(w, {'height': 3})
echo getwininfo(w)[0].height getwininfo(w)[0].winbar nvim_win_get_config(w).height
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
split | setlocal winbar=L
let w = nvim_open_win(0, 0, {'relative': 'window', 'win': win_getid(), 'row': 1, 'col': 1, 'height': 4, 'width': 10})
call win_execute(w, 'setlocal winbar=F')
echo map(getwininfo(), {_, d -> [d.winnr, d.height, d.winbar, d.pos == []}])
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=W
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
call nvim_input_mouse('left', 'press', '', 0, 0, 3)
echo Mouse()
call nvim_input_mouse('left', 'release', '', 0, 0, 3)
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=W
split
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
call nvim_input_mouse('left', 'press', '', 0, 0, 3)
echo Mouse() win_getid()
call nvim_input_mouse('left', 'release', '', 0, 0, 3)
call nvim_input_mouse('left', 'press', '', 0, 12, 3)
echo Mouse() win_getid()
call nvim_input_mouse('left', 'release', '', 0, 12, 3)
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
let g:clicked = []
function! Cb(minwid, clicks, button, mods) abort
  call add(g:clicked, [a:minwid, a:clicks, a:button, a:mods])
endfunction
set winbar=x%@Cb@yy
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
call nvim_input_mouse('left', 'press', '', 0, 0, 2)
echo g:clicked Mouse()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
let g:clicked = []
function! Cb(minwid, clicks, button, mods) abort
  call add(g:clicked, [a:minwid, a:clicks, a:button, a:mods])
endfunction
set winbar=%%=y%@Cb@zz
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
call nvim_input_mouse('left', 'press', '', 0, 0, 77)
echo g:clicked Mouse()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=G
let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 30})
call win_execute(w, 'setlocal winbar=B')
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
call nvim_input_mouse('left', 'press', '', 0, 2, 12)
echo Mouse() win_getid()
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=%#WinBar#X%=Y
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
echo Ev('%#WinBar#X%=Y', {'use_winbar': v:true})
echo Ev('%#WinBar#X%=Y', {'use_winbar': v:true, 'maxwidth': 10})
echo Ev('%#WinBar#X%=Y', {'use_winbar': v:true, 'maxwidth': 3})
echo Ev('abc%<def', {'use_winbar': v:true, 'maxwidth': 5})
echo Ev('x%=y', {'use_winbar': v:true, 'fillchar': '-'})
echo Ev('%#A#x%#B#y%#C#z', {'use_winbar': v:true, 'highlights': v:true})
echo Ev('x', {'use_winbar': v:true, 'use_tabline': v:true})
echo Ev('%{1+}', {'use_winbar': v:true})
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
set winbar=Global
setlocal winbar=Local
split
wincmd j
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])
redraw
let g:other = win_getid()
wincmd k
echo Ev('bar', {'use_winbar': v:true})
echo Ev('bar', {'use_winbar': v:true, 'winid': g:other})
echo Ev('bar', {'use_winbar': v:true, 'winid': g:other, 'highlights': v:true})
"---
function! Mouse() abort
  let m = getmousepos()
  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]
endfunction
function! Ev(fmt, opts) abort
  let d = nvim_eval_statusline(a:fmt, a:opts)
  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d
endfunction
function! St() abort
  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,
  \ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),
  \ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]
endfunction
let g:os = []
au OptionSet winbar call add(g:os, [expand('<amatch>'), v:option_old, v:option_new, v:option_type])
set winbar=G
setlocal winbar=L
set winbar=
echo g:os
