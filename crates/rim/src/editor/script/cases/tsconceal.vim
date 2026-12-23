set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'string]]'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'print(''a'', 42, y)', 'local t = {1, 2, 3} -- 日本語 comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nu
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)'])
let g:r = []
normal! gg0
call cursor(1, 12)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'local t = {1, 2, 3} -- 日本語 comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end', 'local s = [[long'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! f,"
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
call cursor(2, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'local t = {1, 2, 3} -- 日本語 comment', 'for i = 1, 100 do print(i) end', 'local s = [[long'])
let g:r = []
normal! gg0
call cursor(3, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'x = x + 1', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'x = x + 1', '-- only a comment', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'x = x + 1', 'local t = {1, 2, 3} -- 日本語 comment', '-- only a comment', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(4, 5)
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'local t = {1, 2, 3} -- 日本語 comment'])
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nu
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]]', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(2, 1)
redraw
call add(g:r, Where())
call cursor(2, 12)
redraw
call add(g:r, Where())
call cursor(4, 30)
redraw
call add(g:r, Where())
call cursor(5, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set nu
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', '-- only a comment', 'string]]', 'return { name = "n", n = 3 }', 'x = x + 1'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! e"
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
call cursor(4, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'print(''a'', 42, y)'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', 'local t = {1, 2, 3} -- 日本語 comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(2, 20)
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nu
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
call cursor(4, 12)
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nu
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 12)
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)'])
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', 'local t = {1, 2, 3} -- 日本語 comment'])
let g:r = []
normal! gg0
call cursor(1, 30)
redraw
call add(g:r, Where())
silent! execute "normal! ll"
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
silent! execute "normal! $"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', '-- only a comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
call cursor(2, 5)
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'return { name = "n", n = 3 }', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'print(''a'', 42, y)'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'local t = {1, 2, 3} -- 日本語 comment'])
let g:r = []
normal! gg0
call cursor(3, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'if x == 10 then y = ''z'' end', 'local t = {1, 2, 3} -- 日本語 comment', '-- only a comment', 'print(''a'', 42, y)'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(5, 30)
redraw
call add(g:r, Where())
call cursor(4, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'return { name = "n", n = 3 }', '-- only a comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! ll"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local t = {1, 2, 3} -- 日本語 comment', 'local s = [[long', '-- only a comment', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(5, 20)
redraw
call add(g:r, Where())
call cursor(3, 20)
redraw
call add(g:r, Where())
silent! execute "normal! $"
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'local t = {1, 2, 3} -- 日本語 comment', 'for i = 1, 100 do print(i) end', 'x = x + 1', 'return { name = "n", n = 3 }'])
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'local t = {1, 2, 3} -- 日本語 comment'])
let g:r = []
normal! gg0
call cursor(2, 2)
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'local x = "hello world" -- a comment', '-- only a comment', 'print(''a'', 42, y)'])
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local t = {1, 2, 3} -- 日本語 comment', 'for i = 1, 100 do print(i) end', 'string]]', 'x = x + 1'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'string]]'])
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local s = [[long', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
call cursor(3, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nvic
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'print(''a'', 42, y)'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'print(''a'', 42, y)', 'local t = {1, 2, 3} -- 日本語 comment', 'local s = [[long', 'if x == 10 then y = ''z'' end'])
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
call cursor(5, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 30)
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local t = {1, 2, 3} -- 日本語 comment', 'local f = function(a, b) return a .. "-" .. b end', 'string]]', 'local s = [[long'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(5, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'local t = {1, 2, 3} -- 日本語 comment', 'print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(4, 2)
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nu
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', '-- only a comment', 'string]]'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local x = "hello world" -- a comment', 'local s = [[long', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nu
set nowrap
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', '  local longer_name = "a string with 日本 inside" .. ''and another''', '-- only a comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(2, 2)
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = {1, 2, 3} -- 日本語 comment'])
let g:r = []
normal! gg0
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'string]]', 'x = x + 1', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where())
call cursor(4, 1)
redraw
call add(g:r, Where())
call cursor(4, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local t = {1, 2, 3} -- 日本語 comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set cul
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment'])
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'for i = 1, 100 do print(i) end', '-- only a comment', 'print(''a'', 42, y)'])
let g:r = []
normal! gg0
call cursor(3, 30)
redraw
call add(g:r, Where())
call cursor(4, 30)
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local s = [[long', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end'])
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set cul
set lbr
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }'])
let g:r = []
normal! gg0
call cursor(2, 1)
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
call cursor(2, 30)
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set lbr
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'local s = [[long'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
call cursor(2, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(4, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment'])
let g:r = []
normal! gg0
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nu
set nowrap
set cul
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'x = x + 1', 'local t = {1, 2, 3} -- 日本語 comment', '-- only a comment'])
let g:r = []
normal! gg0
call cursor(3, 1)
redraw
call add(g:r, Where())
call cursor(5, 2)
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'local t = {1, 2, 3} -- 日本語 comment', 'if x == 10 then y = ''z'' end', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
let g:r = []
normal! gg0
call cursor(2, 30)
redraw
call add(g:r, Where())
call cursor(3, 20)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nu
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'local t = {1, 2, 3} -- 日本語 comment', 'string]]'])
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', '-- only a comment', 'for i = 1, 100 do print(i) end'])
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
silent! execute "normal! $"
redraw
call add(g:r, Where())
call cursor(3, 30)
redraw
call add(g:r, Where())
call cursor(2, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(4, 12)
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 12)
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', '-- only a comment', 'x = x + 1'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! e"
redraw
call add(g:r, Where())
call cursor(3, 1)
redraw
call add(g:r, Where())
silent! execute "normal! ll"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set cul
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'x = x + 1', 'for i = 1, 100 do print(i) end'])
let g:r = []
normal! gg0
call cursor(3, 12)
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nu
set nowrap
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'x = x + 1', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 30)
redraw
call add(g:r, Where())
call cursor(3, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nu
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw
call add(g:r, Where())
call cursor(3, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'string]]', 'print(''a'', 42, y)'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(3, 30)
redraw
call add(g:r, Where())
call cursor(3, 1)
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }'])
let g:r = []
normal! gg0
call cursor(3, 20)
redraw
call add(g:r, Where())
silent! execute "normal! ll"
redraw
call add(g:r, Where())
call cursor(3, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set lbr
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local s = [[long'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! e"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set nu
set nowrap
set cul
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', '-- only a comment', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', '-- only a comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(3, 12)
redraw
call add(g:r, Where())
call cursor(4, 20)
redraw
call add(g:r, Where())
silent! execute "normal! $"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set list
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment'])
let g:r = []
normal! gg0
call cursor(2, 12)
redraw
call add(g:r, Where())
call cursor(3, 20)
redraw
call add(g:r, Where())
call cursor(3, 20)
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', '-- only a comment', 'if x == 10 then y = ''z'' end', 'local s = [[long'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(2, 1)
redraw
call add(g:r, Where())
call cursor(3, 30)
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
call cursor(3, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set nowrap
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
let g:r = []
normal! gg0
silent! execute "normal! $"
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! ll"
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', '-- only a comment', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'local s = [[long'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
silent! execute "normal! $"
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'string]]', 'for i = 1, 100 do print(i) end', 'local t = {1, 2, 3} -- 日本語 comment', 'print(''a'', 42, y)'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(5, 30)
redraw
call add(g:r, Where())
call cursor(5, 12)
redraw
call add(g:r, Where())
call cursor(5, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = {1, 2, 3} -- 日本語 comment', 'local f = function(a, b) return a .. "-" .. b end', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(2, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'local x = "hello world" -- a comment', 'local t = {1, 2, 3} -- 日本語 comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'x = x + 1', '-- only a comment', 'local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(3, 12)
redraw
call add(g:r, Where())
call cursor(5, 12)
redraw
call add(g:r, Where())
call cursor(5, 20)
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment'])
let g:r = []
normal! gg0
call cursor(3, 12)
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
call cursor(4, 30)
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'local t = {1, 2, 3} -- 日本語 comment', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', '-- only a comment'])
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = {1, 2, 3} -- 日本語 comment', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
call cursor(3, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local s = [[long', 'local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment'])
let g:r = []
normal! gg0
call cursor(3, 2)
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'x = x + 1', 'local s = [[long'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(4, 12)
redraw
call add(g:r, Where())
call cursor(3, 30)
redraw
call add(g:r, Where())
call cursor(2, 12)
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'local s = [[long', 'local x = "hello world" -- a comment', 'x = x + 1', 'print(''a'', 42, y)'])
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw
call add(g:r, Where())
call cursor(4, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end', 'x = x + 1'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(3, 12)
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
call cursor(3, 20)
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nu
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'string]]'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(2, 1)
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
call cursor(2, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'local x = "hello world" -- a comment'])
let g:r = []
normal! gg0
call cursor(1, 2)
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nvic
set nu
set bri
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'x = x + 1', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'local f = function(a, b) return a .. "-" .. b end'])
let g:r = []
normal! gg0
call cursor(4, 30)
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'return { name = "n", n = 3 }', '-- only a comment', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
call cursor(2, 12)
redraw
call add(g:r, Where())
call cursor(2, 12)
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'local s = [[long', 'if x == 10 then y = ''z'' end'])
let g:r = []
normal! gg0
call cursor(3, 12)
redraw
call add(g:r, Where())
call cursor(2, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nvic
set nu
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
let g:r = []
normal! gg0
call cursor(1, 30)
redraw
call add(g:r, Where())
call cursor(2, 12)
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set nowrap
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nowrap
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local t = {1, 2, 3} -- 日本語 comment', 'string]]', 'if x == 10 then y = ''z'' end', 'local s = [[long'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(5, 12)
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
call cursor(2, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'local s = [[long', 'string]]', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'print(''a'', 42, y)'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set nowrap
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(2, 30)
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'string]]', 'local s = [[long'])
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }'])
let g:r = []
normal! gg0
silent! execute "normal! $"
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nowrap
set lbr
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local s = [[long', 'local x = "hello world" -- a comment', 'local t = {1, 2, 3} -- 日本語 comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 1)
redraw
call add(g:r, Where())
call cursor(2, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = {1, 2, 3} -- 日本語 comment', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', 'string]]'])
let g:r = []
normal! gg0
call cursor(2, 5)
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(4, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set cul
set lbr
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local s = [[long'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = {1, 2, 3} -- 日本語 comment', 'print(''a'', 42, y)', 'local s = [[long'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(2, 20)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'string]]', 'local t = {1, 2, 3} -- 日本語 comment'])
let g:r = []
normal! gg0
call cursor(2, 2)
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set cul
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'local x = "hello world" -- a comment', 'local t = {1, 2, 3} -- 日本語 comment', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 2)
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
call cursor(3, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set lbr
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'x = x + 1', '-- only a comment', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
let g:r = []
normal! gg0
call cursor(5, 30)
redraw
call add(g:r, Where())
call cursor(2, 30)
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }'])
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', '-- only a comment', 'local t = {1, 2, 3} -- 日本語 comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
call cursor(3, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set nowrap
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'if x == 10 then y = ''z'' end'])
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'local x = "hello world" -- a comment', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment'])
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', 'string]]', 'print(''a'', 42, y)'])
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nowrap
set cul
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1'])
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nu
set bri
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = {1, 2, 3} -- 日本語 comment', 'print(''a'', 42, y)', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(3, 2)
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'string]]', 'if x == 10 then y = ''z'' end', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
let g:r = []
normal! gg0
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
silent! execute "normal! ll"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'x = x + 1', '-- only a comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 30)
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
call cursor(5, 1)
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 30)
redraw
call add(g:r, Where())
call cursor(5, 2)
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = {1, 2, 3} -- 日本語 comment', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'local s = [[long'])
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set cul
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 30)
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = {1, 2, 3} -- 日本語 comment', 'local s = [[long', 'return { name = "n", n = 3 }', '  local longer_name = "a string with 日本 inside" .. ''and another''', '-- only a comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! $"
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'local x = "hello world" -- a comment'])
let g:r = []
normal! gg0
call cursor(3, 5)
redraw
call add(g:r, Where())
call cursor(3, 30)
redraw
call add(g:r, Where())
call cursor(2, 12)
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nowrap
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end'])
let g:r = []
normal! gg0
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'x = x + 1'])
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set nowrap
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
let g:r = []
normal! gg0
call cursor(4, 20)
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'x = x + 1', '-- only a comment', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment'])
let g:r = []
normal! gg0
call cursor(3, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 12)
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'string]]', 'local t = {1, 2, 3} -- 日本語 comment'])
let g:r = []
normal! gg0
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'if x == 10 then y = ''z'' end', 'local s = [[long', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! $"
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'string]]'])
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another'''])
let g:r = []
normal! gg0
silent! execute "normal! $"
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
call cursor(2, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nu
set nowrap
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'string]]', 'if x == 10 then y = ''z'' end', 'local t = {1, 2, 3} -- 日本語 comment', 'print(''a'', 42, y)'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! e"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(2, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nowrap
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(2, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'string]]'])
let g:r = []
normal! gg0
call cursor(1, 2)
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(2, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'local s = [[long', 'return { name = "n", n = 3 }', '-- only a comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(2, 12)
redraw
call add(g:r, Where())
call cursor(4, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local t = {1, 2, 3} -- 日本語 comment', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(2, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', '-- only a comment', 'local x = "hello world" -- a comment', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set nowrap
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment', 'x = x + 1', 'for i = 1, 100 do print(i) end'])
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
call cursor(4, 20)
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', 'x = x + 1', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
call cursor(5, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nowrap
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! ll"
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
call cursor(2, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'x = x + 1', 'return { name = "n", n = 3 }'])
let g:r = []
normal! gg0
silent! execute "normal! $"
redraw
call add(g:r, Where())
silent! execute "normal! $"
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(2, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set nowrap
set lbr
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set bri
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local t = {1, 2, 3} -- 日本語 comment', 'x = x + 1', 'string]]'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(4, 20)
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'return { name = "n", n = 3 }', 'string]]', 'local x = "hello world" -- a comment', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! $"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = {1, 2, 3} -- 日本語 comment', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(2, 1)
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
call cursor(2, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'local x = "hello world" -- a comment', 'local t = {1, 2, 3} -- 日本語 comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set list
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = {1, 2, 3} -- 日本語 comment', 'if x == 10 then y = ''z'' end', 'local s = [[long', '-- only a comment', 'local x = "hello world" -- a comment'])
let g:r = []
normal! gg0
call cursor(2, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nu
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(2, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'local s = [[long', '-- only a comment'])
let g:r = []
normal! gg0
call cursor(2, 30)
redraw
call add(g:r, Where())
call cursor(3, 1)
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'string]]'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw
call add(g:r, Where())
call cursor(5, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'local t = {1, 2, 3} -- 日本語 comment'])
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end'])
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set lbr
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'string]]'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nowrap
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'for i = 1, 100 do print(i) end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)', 'local s = [[long'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! ll"
redraw
call add(g:r, Where())
call cursor(3, 5)
redraw
call add(g:r, Where())
call cursor(4, 20)
redraw
call add(g:r, Where())
call cursor(4, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nowrap
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'local t = {1, 2, 3} -- 日本語 comment', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 20)
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set cul
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 12)
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set list
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(2, 12)
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
call cursor(3, 20)
redraw
call add(g:r, Where())
call cursor(3, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set cul
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'return { name = "n", n = 3 }', '-- only a comment', 'local x = "hello world" -- a comment', 'local t = {1, 2, 3} -- 日本語 comment'])
let g:r = []
normal! gg0
call cursor(5, 5)
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
call cursor(3, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'local x = "hello world" -- a comment'])
let g:r = []
normal! gg0
call cursor(2, 12)
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'x = x + 1'])
let g:r = []
normal! gg0
call cursor(2, 5)
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'x = x + 1', 'if x == 10 then y = ''z'' end', 'print(''a'', 42, y)'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 12)
redraw
call add(g:r, Where())
call cursor(3, 1)
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set cul
set lbr
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1'])
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'local t = {1, 2, 3} -- 日本語 comment', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end'])
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local t = {1, 2, 3} -- 日本語 comment'])
let g:r = []
normal! gg0
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = {1, 2, 3} -- 日本語 comment', 'return { name = "n", n = 3 }', 'x = x + 1'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! ll"
redraw
call add(g:r, Where())
call cursor(2, 5)
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set nowrap
set list
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 2)
redraw
call add(g:r, Where())
silent! execute "normal! ll"
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nu
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local s = [[long'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
silent! execute "normal! ll"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set list
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'local t = {1, 2, 3} -- 日本語 comment', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'local f = function(a, b) return a .. "-" .. b end', 'local s = [[long'])
let g:r = []
normal! gg0
call cursor(2, 20)
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'if x == 10 then y = ''z'' end'])
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment'])
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'x = x + 1', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! ll"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
call cursor(2, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'local t = {1, 2, 3} -- 日本語 comment'])
let g:r = []
normal! gg0
silent! execute "normal! ll"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'local t = {1, 2, 3} -- 日本語 comment', 'local s = [[long', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }'])
let g:r = []
normal! gg0
call cursor(3, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local x = "hello world" -- a comment', '-- only a comment', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 2)
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
call cursor(4, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
call cursor(5, 30)
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nu
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
let g:r = []
normal! gg0
call cursor(3, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another'''])
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set list
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'return { name = "n", n = 3 }', 'local s = [[long'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! ll"
redraw
call add(g:r, Where())
silent! execute "normal! $"
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'string]]', 'local t = {1, 2, 3} -- 日本語 comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(4, 20)
redraw
call add(g:r, Where())
silent! execute "normal! $"
redraw
call add(g:r, Where())
call cursor(2, 5)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', '-- only a comment', 'local t = {1, 2, 3} -- 日本語 comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'local t = {1, 2, 3} -- 日本語 comment', 'print(''a'', 42, y)', 'string]]', '-- only a comment'])
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nowrap
set list
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment'])
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = {1, 2, 3} -- 日本語 comment', 'string]]', 'if x == 10 then y = ''z'' end', 'local s = [[long'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
call cursor(2, 2)
redraw
call add(g:r, Where())
call cursor(4, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nvic
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! ll"
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'string]]', 'local s = [[long'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
redraw
call add(g:r, Where())
call cursor(3, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'local t = {1, 2, 3} -- 日本語 comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nu
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'x = x + 1'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 2)
redraw
call add(g:r, Where())
call cursor(2, 30)
redraw
call add(g:r, Where())
call cursor(2, 2)
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'for i = 1, 100 do print(i) end', 'string]]'])
let g:r = []
normal! gg0
silent! execute "normal! f,"
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nowrap
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = {1, 2, 3} -- 日本語 comment', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'local x = "hello world" -- a comment', 'string]]', 'return { name = "n", n = 3 }'])
let g:r = []
normal! gg0
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set nu
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(2, 12)
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'string]]', 'x = x + 1'])
let g:r = []
normal! gg0
silent! execute "normal! ll"
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
call cursor(3, 1)
redraw
call add(g:r, Where())
call cursor(2, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set list
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'x = x + 1'])
let g:r = []
normal! gg0
call cursor(1, 12)
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! ll"
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'local t = {1, 2, 3} -- 日本語 comment', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
redraw
call add(g:r, Where())
call cursor(2, 30)
redraw
call add(g:r, Where())
call cursor(3, 5)
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment'])
let g:r = []
normal! gg0
call cursor(2, 1)
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'x = x + 1', 'print(''a'', 42, y)', '-- only a comment', 'local t = {1, 2, 3} -- 日本語 comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
call cursor(4, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nvic
set nu
set nowrap
set list
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment'])
let g:r = []
normal! gg0
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local s = [[long', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end'])
let g:r = []
normal! gg0
call cursor(2, 20)
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set nowrap
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'x = x + 1', 'local t = {1, 2, 3} -- 日本語 comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', '-- only a comment'])
let g:r = []
normal! gg0
call cursor(2, 1)
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nu
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'string]]'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = {1, 2, 3} -- 日本語 comment', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'local x = "hello world" -- a comment'])
let g:r = []
normal! gg0
call cursor(2, 2)
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nu
set list
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set cul
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(3, 5)
redraw
call add(g:r, Where())
call cursor(2, 2)
redraw
call add(g:r, Where())
call cursor(4, 12)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nu
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'x = x + 1'])
let g:r = []
normal! gg0
call cursor(2, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1'])
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long'])
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 30)
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set nu
set list
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'if x == 10 then y = ''z'' end', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
let g:r = []
normal! gg0
silent! execute "normal! e"
redraw
call add(g:r, Where())
call cursor(3, 30)
redraw
call add(g:r, Where())
call cursor(3, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'string]]', 'local t = {1, 2, 3} -- 日本語 comment', 'return { name = "n", n = 3 }'])
let g:r = []
normal! gg0
call cursor(2, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'print(''a'', 42, y)', 'string]]'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 30)
redraw
call add(g:r, Where())
call cursor(2, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nowrap
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'string]]'])
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'local f = function(a, b) return a .. "-" .. b end', 'local s = [[long', 'print(''a'', 42, y)'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(3, 2)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 5)
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nowrap
set lbr
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'string]]', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 20)
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set nowrap
set list
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'local t = {1, 2, 3} -- 日本語 comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where())
call cursor(2, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set cul
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment'])
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nowrap
set lbr
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end'])
let g:r = []
normal! gg0
silent! execute "normal! $"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment'])
let g:r = []
normal! gg0
silent! execute "normal! f,"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set nu
set nowrap
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 30)
redraw
call add(g:r, Where())
call cursor(3, 5)
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'local t = {1, 2, 3} -- 日本語 comment', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(2, 20)
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
call cursor(3, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end'])
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nu
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another'''])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nvic
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'local f = function(a, b) return a .. "-" .. b end', 'local t = {1, 2, 3} -- 日本語 comment', 'for i = 1, 100 do print(i) end', '-- only a comment'])
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
call cursor(4, 1)
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
call cursor(4, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nvic
set nowrap
set cul
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end'])
let g:r = []
normal! gg0
silent! execute "normal! $"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nowrap
set cul
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'local x = "hello world" -- a comment', 'x = x + 1'])
let g:r = []
normal! gg0
call cursor(3, 2)
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local s = [[long'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 30)
redraw
call add(g:r, Where())
call cursor(2, 2)
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set list
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment'])
let g:r = []
normal! gg0
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
let g:r = []
normal! gg0
call cursor(2, 30)
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
call cursor(2, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nowrap
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 12)
redraw
call add(g:r, Where())
silent! execute "normal! ll"
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
call cursor(2, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', 'x = x + 1', 'return { name = "n", n = 3 }', 'local t = {1, 2, 3} -- 日本語 comment'])
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nu
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'return { name = "n", n = 3 }', 'local s = [[long', 'for i = 1, 100 do print(i) end', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
let g:r = []
normal! gg0
call cursor(4, 12)
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'local s = [[long'])
let g:r = []
normal! gg0
call cursor(4, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', '-- only a comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(2, 1)
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
call cursor(3, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment'])
let g:r = []
normal! gg0
call cursor(3, 1)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nu
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'if x == 10 then y = ''z'' end', 'x = x + 1', 'print(''a'', 42, y)'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
call cursor(4, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'local x = "hello world" -- a comment', '-- only a comment', 'x = x + 1', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'for i = 1, 100 do print(i) end'])
let g:r = []
normal! gg0
call cursor(2, 20)
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
silent! execute "normal! ll"
redraw
call add(g:r, Where())
call cursor(2, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'if x == 10 then y = ''z'' end'])
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nowrap
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'local s = [[long'])
let g:r = []
normal! gg0
call cursor(1, 2)
redraw
call add(g:r, Where())
call cursor(3, 30)
redraw
call add(g:r, Where())
call cursor(3, 1)
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end'])
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nvic
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = {1, 2, 3} -- 日本語 comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 2)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set nu
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)'])
let g:r = []
normal! gg0
call cursor(2, 20)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nu
set bri
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set list
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'print(''a'', 42, y)', 'local t = {1, 2, 3} -- 日本語 comment', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
call cursor(4, 1)
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nowrap
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'local s = [[long', '-- only a comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
call cursor(4, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nu
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local t = {1, 2, 3} -- 日本語 comment', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1'])
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
call cursor(2, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'string]]'])
let g:r = []
normal! gg0
call cursor(2, 12)
redraw
call add(g:r, Where())
call cursor(2, 2)
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nowrap
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 12)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)'])
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'x = x + 1', 'return { name = "n", n = 3 }', 'local t = {1, 2, 3} -- 日本語 comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 1)
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
call cursor(3, 5)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'print(''a'', 42, y)'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'local s = [[long', 'string]]'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw
call add(g:r, Where())
call cursor(3, 30)
redraw
call add(g:r, Where())
call cursor(4, 5)
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', 'string]]', 'local t = {1, 2, 3} -- 日本語 comment', '  local longer_name = "a string with 日本 inside" .. ''and another'''])
let g:r = []
normal! gg0
call cursor(3, 5)
redraw
call add(g:r, Where())
call cursor(5, 12)
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', '-- only a comment', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'string]]'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(2, 2)
redraw
call add(g:r, Where())
call cursor(4, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = {1, 2, 3} -- 日本語 comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long'])
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = {1, 2, 3} -- 日本語 comment', 'local f = function(a, b) return a .. "-" .. b end', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(4, 12)
redraw
call add(g:r, Where())
call cursor(2, 5)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
call cursor(3, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'string]]', 'x = x + 1'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 20)
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', '-- only a comment', 'local s = [[long', 'string]]'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
redraw
call add(g:r, Where())
call cursor(4, 30)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set bri
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', 'string]]', '-- only a comment'])
let g:r = []
normal! gg0
call cursor(2, 1)
redraw
call add(g:r, Where())
call cursor(5, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nvic
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'string]]', 'local t = {1, 2, 3} -- 日本語 comment', '  local longer_name = "a string with 日本 inside" .. ''and another''', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
call cursor(2, 30)
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'print(''a'', 42, y)'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  local longer_name = "a string with 日本 inside" .. ''and another''', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'x = x + 1'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where())
call cursor(4, 1)
redraw
call add(g:r, Where())
silent! execute "normal! $"
redraw
call add(g:r, Where())
call cursor(4, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
call cursor(1, 12)
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', '--[[ a block', 'comment ]] x = 1', '-- only a comment', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
set hls | let @/ = '\[\['
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set nu
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]] .. x', '--[[ a block', 'comment ]] x = 1', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', '-- only a comment', 'print(''a'', 42, y)', 'local s = [[long', 'string]] .. x'])
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
set hls | let @/ = '42'
call feedkeys('vjl', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]] .. x', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(4, 1)
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'y = [[', '', 'three 42]]', 'local s = [[long', 'string]] .. x', 'for i = 1, 100 do print(i) end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 1)
redraw
call add(g:r, Where())
set hls | let @/ = ']]'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'a b', 20)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nu
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end', '--[[x', 'x]] print(x)', 'local f = function(a, b) return a .. "-" .. b end', 'string]]'])
let g:r = []
normal! gg0
silent! execute "normal! $"
redraw
call add(g:r, Where())
call cursor(7, 5)
redraw
call add(g:r, Where())
call cursor(6, 12)
redraw
call add(g:r, Where())
set hls | let @/ = 'o'
hi M1 cterm=underline gui=underline
call matchadd('M1', 'x', 0)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'string]]', 'y = [[', '', 'three 42]]', '--[[ a block', 'comment ]] x = 1'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
set hls | let @/ = '42'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nowrap
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'local s = [[long', 'string]] .. x'])
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'local s = [[long', 'string]] .. x', 'string]]'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
silent! execute "normal! $"
redraw
call add(g:r, Where())
set hls | let @/ = 'l'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[ a block', 'comment ]] x = 1', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)', 'y = [[', '', 'three 42]]', 'local s = [[long', '-- only a comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(6, 1)
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
set hls | let @/ = 's'
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nu
set cul
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', 'local s = [[long', 'string]] .. x', '--[[ a block', 'comment ]] x = 1'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
call cursor(5, 1)
redraw
call add(g:r, Where())
call cursor(3, 20)
redraw
call add(g:r, Where())
call cursor(4, 5)
redraw
call add(g:r, Where())
set hls | let @/ = 'o'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nu
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'local x = "hello world" -- a comment', '--[[ a block', 'comment ]] x = 1', 'x = x + 1', 'return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(7, 5)
redraw
call add(g:r, Where())
set hls | let @/ = '\[\['
hi M1 cterm=underline gui=underline
call matchadd('M1', 'ng', 20)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'y = [[', '', 'three 42]]', '--[[x', 'x]] print(x)', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! f,"
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
call cursor(7, 5)
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', 'a b', 10)
call feedkeys('vjl', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', '--[[ a block', 'comment ]] x = 1', 'print(''a'', 42, y)'])
let g:r = []
normal! gg0
call cursor(4, 1)
redraw
call add(g:r, Where())
call cursor(5, 1)
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'string]]', '-- only a comment', 'if x == 10 then y = ''z'' end', 'x = x + 1', 'y = [[', '', 'three 42]]'])
let g:r = []
normal! gg0
call cursor(6, 20)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
silent! execute "normal! ll"
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[ a block', 'comment ]] x = 1', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
set hls | let @/ = 's'
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'x = x + 1', '--[[ a block', 'comment ]] x = 1', 'y = [[', '', 'three 42]]', 'return { name = "n", n = 3 }', 'local s = [[long'])
let g:r = []
normal! gg0
silent! execute "normal! ll"
redraw
call add(g:r, Where())
call cursor(7, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set cul
set list
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'local s = [[long', '--[[x', 'x]] print(x)', 'string]]', 'print(''a'', 42, y)'])
let g:r = []
normal! gg0
call cursor(3, 1)
redraw
call add(g:r, Where())
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '4', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'local s = [[long', 'string]] .. x', 'local s = [[long', 'string]]', 'for i = 1, 100 do print(i) end', '-- only a comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(7, 20)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set list
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[ a block', 'comment ]] x = 1', 'for i = 1, 100 do print(i) end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(3, 1)
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
set hls | let @/ = 'o'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'o', 10)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nowrap
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'local s = [[long', 'string]] .. x', 'string]]'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(3, 20)
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
call cursor(4, 2)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[ a block', 'comment ]] x = 1', 'if x == 10 then y = ''z'' end'])
let g:r = []
normal! gg0
call cursor(2, 2)
redraw
call add(g:r, Where())
call cursor(3, 5)
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
set hls | let @/ = 'l'
call feedkeys('vjl', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', '-- only a comment', 'y = [[', 'local s = [[long', 'string]] .. x', '', 'three 42]]', 'local f = function(a, b) return a .. "-" .. b end'])
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
call cursor(6, 12)
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
set hls | let @/ = '42'
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[x', 'x]] print(x)', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', '--[[ a block', 'comment ]] x = 1', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)'])
let g:r = []
normal! gg0
call cursor(7, 2)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'ng', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set nu
set nowrap
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'string]]', 'local s = [[long', '--[[ a block', 'comment ]] x = 1', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', 'x', 10)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'print(''a'', 42, y)', 'local s = [[long', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', '--[[ a block', 'comment ]] x = 1', 'local s = [[long', 'string]] .. x'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! f,"
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
call cursor(2, 30)
redraw
call add(g:r, Where())
set hls | let @/ = 'x'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set cul
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[ a block', 'comment ]] x = 1', 'local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 30)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
call cursor(4, 5)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
set hls | let @/ = 'x'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[x', 'x]] print(x)', 'x = x + 1', 'local s = [[long', 'string]] .. x'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(5, 2)
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', 'a b', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set nowrap
set cul
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'if x == 10 then y = ''z'' end', '--[[ a block', '--[[x', 'x]] print(x)', 'comment ]] x = 1', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 2)
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', 'a b', 0)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set nowrap
set cul
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'local s = [[long', 'string]] .. x', '--[[x', 'x]] print(x)'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(5, 2)
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]] .. x', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 30)
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
call cursor(2, 5)
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', '4', 0)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'x = x + 1', '--[[x', 'x]] print(x)', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(6, 30)
redraw
call add(g:r, Where())
call cursor(6, 2)
redraw
call add(g:r, Where())
silent! execute "normal! $"
redraw
call add(g:r, Where())
set hls | let @/ = 's'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nu
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'y = [[', '', 'three 42]]', '-- only a comment', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(3, 2)
redraw
call add(g:r, Where())
set hls | let @/ = 'x'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'o', 20)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', 'local s = [[long', 'y = [[', '', 'three 42]]', 'string]]', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(6, 20)
redraw
call add(g:r, Where())
call cursor(6, 30)
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'local s = [[long', '--[[ a block', 'comment ]] x = 1', 'y = [[', '', 'three 42]]', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! f,"
redraw
call add(g:r, Where())
call cursor(3, 2)
redraw
call add(g:r, Where())
call cursor(5, 30)
redraw
call add(g:r, Where())
set hls | let @/ = 's'
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'if x == 10 then y = ''z'' end', 'x = x + 1', '--[[ a block', 'comment ]] x = 1', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
set hls | let @/ = ']]'
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'for i = 1, 100 do print(i) end', '--[[x', 'local s = [[long', 'string]] .. x', 'x]] print(x)', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
call cursor(4, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'string]]', '--[[x', 'x]] print(x)', '-- only a comment'])
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
set hls | let @/ = '42'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'string]]', '--[[ a block', 'comment ]] x = 1', 'local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', 'y = [[', '', 'three 42]]', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(5, 20)
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
call cursor(4, 20)
redraw
call add(g:r, Where())
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nvic
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'x = x + 1', 'local x = "hello world" -- a comment', 'y = [[', '', 'three 42]]', '--[[x', 'x]] print(x)'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(7, 30)
redraw
call add(g:r, Where())
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'o', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]]', 'for i = 1, 100 do print(i) end', '--[[ a block', 'comment ]] x = 1', 'local s = [[long', 'string]] .. x', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(6, 12)
redraw
call add(g:r, Where())
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[x', 'x]] print(x)', 'print(''a'', 42, y)', 'y = [[', '', 'three 42]]', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(3, 20)
redraw
call add(g:r, Where())
silent! execute "normal! $"
redraw
call add(g:r, Where())
call cursor(4, 2)
redraw
call add(g:r, Where())
call cursor(4, 1)
redraw
call add(g:r, Where())
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'y = [[', '', 'three 42]]', 'return { name = "n", n = 3 }', '-- only a comment', 'local s = [[long'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(3, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[ a block', 'comment ]] x = 1', 'local f = function(a, b) return a .. "-" .. b end', '--[[x', 'x]] print(x)', 'local x = "hello world" -- a comment', 'x = x + 1'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(4, 12)
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
set hls | let @/ = 'x'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = [[', '', 'three 42]]', 'if x == 10 then y = ''z'' end', 'x = x + 1', 'local s = [[long', 'string]] .. x', 'local f = function(a, b) return a .. "-" .. b end', 'local s = [[long'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(7, 12)
redraw
call add(g:r, Where())
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'x', 20)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[ a block', 'comment ]] x = 1', 'local s = [[long', 'local s = [[long', 'string]] .. x'])
let g:r = []
normal! gg0
call cursor(2, 2)
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'return { name = "n", n = 3 }', '--[[x', 'x]] print(x)', 'x = x + 1'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(4, 12)
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
call cursor(3, 20)
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
set hls | let @/ = 'o'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'x', 10)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[x', 'x]] print(x)', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
let g:r = []
normal! gg0
call cursor(2, 1)
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
silent! execute "normal! ll"
redraw
call add(g:r, Where())
set hls | let @/ = 's'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nowrap
set cul
set lbr
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]] .. x', 'string]]'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 30)
redraw
call add(g:r, Where())
set hls | let @/ = 's'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'y = [[', '', 'three 42]]', 'local s = [[long', 'string]]', '--[[ a block', 'comment ]] x = 1', 'local f = function(a, b) return a .. "-" .. b end'])
let g:r = []
normal! gg0
call cursor(8, 1)
redraw
call add(g:r, Where())
call cursor(9, 1)
redraw
call add(g:r, Where())
silent! execute "normal! ll"
redraw
call add(g:r, Where())
set hls | let @/ = '42'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'y = [[', '', 'three 42]]', 'local s = [[long', 'string]] .. x'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(4, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nowrap
set list
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'string]]', 'local s = [[long', 'string]] .. x'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! ll"
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nowrap
set list
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local s = [[long', 'string]] .. x', 'return { name = "n", n = 3 }', '-- only a comment', 'if x == 10 then y = ''z'' end', '--[[ a block', 'comment ]] x = 1'])
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
set hls | let @/ = ']]'
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nu
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]] .. x', 'local f = function(a, b) return a .. "-" .. b end', 'local s = [[long', 'string]]'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(5, 12)
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', 'ng', 20)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nu
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'y = [[', '', 'three 42]]', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nvic
set nu
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'local s = [[long', 'string]] .. x'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(3, 12)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]] .. x', 'print(''a'', 42, y)'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
set hls | let @/ = 'l'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'a b', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment', 'x = x + 1', 'if x == 10 then y = ''z'' end', '--[[ a block', 'comment ]] x = 1', 'return { name = "n", n = 3 }'])
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
call cursor(6, 12)
redraw
call add(g:r, Where())
silent! execute "normal! $"
redraw
call add(g:r, Where())
set hls | let @/ = 'l'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'x', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = [[', '', 'three 42]]', '--[[x', 'x]] print(x)', 'return { name = "n", n = 3 }'])
let g:r = []
normal! gg0
call cursor(3, 20)
redraw
call add(g:r, Where())
call cursor(5, 20)
redraw
call add(g:r, Where())
call cursor(2, 2)
redraw
call add(g:r, Where())
call cursor(4, 2)
redraw
call add(g:r, Where())
set hls | let @/ = 'l'
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]] .. x', '-- only a comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
call cursor(2, 20)
redraw
call add(g:r, Where())
call cursor(3, 2)
redraw
call add(g:r, Where())
set hls | let @/ = ']]'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'string]]', '--[[ a block', 'comment ]] x = 1', '--[[x', 'x]] print(x)'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(4, 20)
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
call cursor(4, 2)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', '--[[x', 'x]] print(x)', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', 'ng', 10)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', '--[[ a block', 'y = [[', '', 'three 42]]', 'comment ]] x = 1', 'print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! e"
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', 'ng', 20)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[x', 'x]] print(x)', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)', '-- only a comment', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(6, 20)
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', 'x', 20)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nu
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', '--[[ a block', 'comment ]] x = 1', 'if x == 10 then y = ''z'' end', 'string]]', 'local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(4, 12)
redraw
call add(g:r, Where())
call cursor(3, 20)
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
set hls | let @/ = 's'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '4', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', '--[[x', 'x]] print(x)', 'string]]', 'local s = [[long', 'string]] .. x'])
let g:r = []
normal! gg0
call cursor(6, 30)
redraw
call add(g:r, Where())
call cursor(5, 1)
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'ng', 20)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]] .. x', '-- only a comment', '--[[x', 'x]] print(x)', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
set hls | let @/ = 'o'
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local s = [[long', 'string]] .. x', 'y = [[', '', 'three 42]]', '-- only a comment', 'local s = [[long', 'string]]'])
let g:r = []
normal! gg0
silent! execute "normal! ll"
redraw
call add(g:r, Where())
call cursor(3, 1)
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', 'x', 20)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'string]]', '--[[ a block', 'comment ]] x = 1', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)'])
let g:r = []
normal! gg0
call cursor(6, 2)
redraw
call add(g:r, Where())
silent! execute "normal! $"
redraw
call add(g:r, Where())
set hls | let @/ = 'o'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'x', 10)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = [[', '', 'three 42]]', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', '--[[x', 'x]] print(x)', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end'])
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where())
call cursor(6, 2)
redraw
call add(g:r, Where())
call cursor(8, 12)
redraw
call add(g:r, Where())
set hls | let @/ = 's'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local s = [[long', '--[[x', 'x]] print(x)', 'for i = 1, 100 do print(i) end', 'local s = [[long', 'string]] .. x'])
let g:r = []
normal! gg0
call cursor(7, 12)
redraw
call add(g:r, Where())
set hls | let @/ = 'o'
call feedkeys('vjl', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[ a block', 'comment ]] x = 1', '-- only a comment', 'local s = [[long', 'y = [[', '', 'three 42]]', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(6, 1)
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'a b', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'y = [[', '', 'three 42]]'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(2, 1)
redraw
call add(g:r, Where())
call cursor(2, 30)
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
set hls | let @/ = 'l'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[ a block', 'comment ]] x = 1', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 2)
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
set hls | let @/ = 'o'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'x', 20)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }', '--[[ a block', 'local s = [[long', 'string]] .. x', 'comment ]] x = 1'])
let g:r = []
normal! gg0
call cursor(7, 30)
redraw
call add(g:r, Where())
call cursor(2, 30)
redraw
call add(g:r, Where())
set hls | let @/ = '42'
hi M1 cterm=underline gui=underline
call matchadd('M1', '4', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', '--[[ a block', 'comment ]] x = 1'])
let g:r = []
normal! gg0
call cursor(2, 12)
redraw
call add(g:r, Where())
call cursor(2, 20)
redraw
call add(g:r, Where())
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'o', 0)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'x = x + 1', '--[[x', 'x]] print(x)', 'string]]', 'local s = [[long', '--[[ a block', 'comment ]] x = 1'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(3, 1)
redraw
call add(g:r, Where())
set hls | let @/ = 's'
hi M1 cterm=underline gui=underline
call matchadd('M1', 'o', 20)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[x', 'x]] print(x)', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end', '--[[ a block', 'comment ]] x = 1', 'string]]'])
let g:r = []
normal! gg0
call cursor(6, 30)
redraw
call add(g:r, Where())
call cursor(3, 1)
redraw
call add(g:r, Where())
call cursor(9, 20)
redraw
call add(g:r, Where())
call cursor(8, 2)
redraw
call add(g:r, Where())
set hls | let @/ = 'x'
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', '--[[ a block', 'local s = [[long', 'string]] .. x', 'comment ]] x = 1', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(6, 12)
redraw
call add(g:r, Where())
call cursor(6, 20)
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
call cursor(5, 12)
redraw
call add(g:r, Where())
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'o', 10)
call feedkeys('vjl', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', '--[[ a block', 'comment ]] x = 1', 'return { name = "n", n = 3 }', 'local s = [[long', '-- only a comment', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw
call add(g:r, Where())
set hls | let @/ = 'o'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set cul
set bri
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'print(''a'', 42, y)', '--[[ a block', 'comment ]] x = 1', '--[[x', 'x]] print(x)'])
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = [[', '', 'three 42]]', 'x = x + 1', 'local x = "hello world" -- a comment', '--[[x', 'x]] print(x)', 'local s = [[long', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw
call add(g:r, Where())
call cursor(3, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set cul
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', '--[[x', 'local s = [[long', 'string]] .. x', 'x]] print(x)', '-- only a comment', 'local s = [[long', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment'])
let g:r = []
normal! gg0
call cursor(9, 30)
redraw
call add(g:r, Where())
call cursor(4, 20)
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[x', 'x]] print(x)', 'local x = "hello world" -- a comment', '--[[ a block', 'comment ]] x = 1'])
let g:r = []
normal! gg0
call cursor(3, 30)
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
call cursor(4, 1)
redraw
call add(g:r, Where())
set hls | let @/ = 's'
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]] .. x', 'local s = [[long', '--[[ a block', 'comment ]] x = 1', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(2, 12)
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', 'x', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', '--[[x', 'x]] print(x)'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! ll"
redraw
call add(g:r, Where())
silent! execute "normal! fx"
redraw
call add(g:r, Where())
silent! execute "normal! ll"
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
set hls | let @/ = 'x'
hi M1 cterm=underline gui=underline
call matchadd('M1', 'o', 20)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set cul
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'local s = [[long', 'print(''a'', 42, y)', '--[[ a block', 'comment ]] x = 1'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
set hls | let @/ = 'o'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'x', 20)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]]', '--[[ a block', 'comment ]] x = 1', '--[[x', 'x]] print(x)'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(5, 30)
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', 'a b', 0)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nowrap
set bri
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local s = [[long', '-- only a comment', 'local x = "hello world" -- a comment', '--[[ a block', 'comment ]] x = 1', 'for i = 1, 100 do print(i) end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
call cursor(5, 1)
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', 'o', 0)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', 'y = [[', '', '--[[ a block', 'comment ]] x = 1', 'three 42]]', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw
call add(g:r, Where())
set hls | let @/ = '42'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nu
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[ a block', 'comment ]] x = 1', 'print(''a'', 42, y)', '-- only a comment', 'local x = "hello world" -- a comment'])
let g:r = []
normal! gg0
call cursor(4, 1)
redraw
call add(g:r, Where())
call cursor(1, 20)
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', '4', 0)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = [[', '', 'three 42]]', '--[[ a block', 'comment ]] x = 1', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(3, 1)
redraw
call add(g:r, Where())
call cursor(6, 5)
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
set hls | let @/ = ']]'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '4', 0)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]] .. x', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
silent! execute "normal! ll"
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', 'a b', 0)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local s = [[long', 'string]] .. x'])
let g:r = []
normal! gg0
silent! execute "normal! e"
redraw
call add(g:r, Where())
call cursor(3, 2)
redraw
call add(g:r, Where())
call cursor(1, 2)
redraw
call add(g:r, Where())
set hls | let @/ = '\[\['
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'o', 0)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nowrap
set bri
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'for i = 1, 100 do print(i) end', '--[[x', 'x]] print(x)', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(4, 30)
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]] .. x', 'string]]'])
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nowrap
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', '--[[ a block', 'comment ]] x = 1'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(3, 12)
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
set hls | let @/ = 's'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]]', '--[[ a block', 'comment ]] x = 1', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw
call add(g:r, Where())
call cursor(4, 2)
redraw
call add(g:r, Where())
set hls | let @/ = 's'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'ng', 0)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = [[', '', 'three 42]]', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 5)
redraw
call add(g:r, Where())
call cursor(2, 2)
redraw
call add(g:r, Where())
silent! execute "normal! ll"
redraw
call add(g:r, Where())
call cursor(3, 1)
redraw
call add(g:r, Where())
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'x', 20)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', '-- only a comment', '--[[x', 'x]] print(x)', 'string]]'])
let g:r = []
normal! gg0
call cursor(3, 1)
redraw
call add(g:r, Where())
call cursor(4, 2)
redraw
call add(g:r, Where())
call cursor(4, 12)
redraw
call add(g:r, Where())
call cursor(5, 5)
redraw
call add(g:r, Where())
set hls | let @/ = 'l'
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set bri
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = [[', '', 'three 42]]', '--[[x', 'x]] print(x)', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(5, 2)
redraw
call add(g:r, Where())
silent! execute "normal! 0"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', '-- only a comment', '--[[x', 'x]] print(x)', 'x = x + 1', 'local s = [[long', 'print(''a'', 42, y)'])
let g:r = []
normal! gg0
silent! execute "normal! ll"
redraw
call add(g:r, Where())
silent! execute "normal! ll"
redraw
call add(g:r, Where())
call cursor(2, 30)
redraw
call add(g:r, Where())
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'x', 20)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nu
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end', '--[[x', 'y = [[', '', 'three 42]]', 'x]] print(x)'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! f,"
redraw
call add(g:r, Where())
call cursor(7, 12)
redraw
call add(g:r, Where())
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = [[', '', 'three 42]]', 'local s = [[long', '--[[ a block', 'comment ]] x = 1', 'for i = 1, 100 do print(i) end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', 'ng', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set lbr
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', '--[[ a block', 'comment ]] x = 1'])
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw
call add(g:r, Where())
silent! execute "normal! ll"
redraw
call add(g:r, Where())
set hls | let @/ = '\[\['
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'ng', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[x', 'x]] print(x)', 'string]]', 'local s = [[long', 'string]] .. x'])
let g:r = []
normal! gg0
call cursor(2, 12)
redraw
call add(g:r, Where())
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set nowrap
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'y = [[', '', 'three 42]]', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', 'local s = [[long', 'string]] .. x'])
let g:r = []
normal! gg0
call cursor(8, 20)
redraw
call add(g:r, Where())
call cursor(6, 1)
redraw
call add(g:r, Where())
call cursor(8, 30)
redraw
call add(g:r, Where())
call cursor(5, 20)
redraw
call add(g:r, Where())
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'x', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', '--[[x', '--[[ a block', 'comment ]] x = 1', 'x]] print(x)', 'return { name = "n", n = 3 }'])
let g:r = []
normal! gg0
call cursor(3, 1)
redraw
call add(g:r, Where())
set hls | let @/ = '42'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'o', 0)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]] .. x', 'y = [[', '', 'three 42]]', 'local s = [[long'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(5, 2)
redraw
call add(g:r, Where())
call cursor(4, 1)
redraw
call add(g:r, Where())
call cursor(2, 5)
redraw
call add(g:r, Where())
call cursor(2, 2)
redraw
call add(g:r, Where())
set hls | let @/ = ']]'
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nvic
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', '--[[ a block', 'comment ]] x = 1', 'y = [[', '', 'three 42]]'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 5)
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
call cursor(3, 5)
redraw
call add(g:r, Where())
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'o', 20)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['string]]', '--[[x', 'x]] print(x)', 'if x == 10 then y = ''z'' end'])
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
silent! execute "normal! k"
redraw
call add(g:r, Where())
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set cul
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[x', 'x]] print(x)', 'string]]', 'local s = [[long', 'string]] .. x', 'return { name = "n", n = 3 }', 'local s = [[long', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment'])
let g:r = []
normal! gg0
call cursor(6, 2)
redraw
call add(g:r, Where())
set hls | let @/ = 'o'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '4', 0)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nowrap
set cul
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[ a block', 'comment ]] x = 1', 'for i = 1, 100 do print(i) end', 'x = x + 1', 'local s = [[long'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(4, 1)
redraw
call add(g:r, Where())
call cursor(4, 20)
redraw
call add(g:r, Where())
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '4', 10)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'y = [[', '', 'three 42]]', 'local s = [[long', 'string]] .. x', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
set hls | let @/ = ']]'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', '--[[ a block', 'comment ]] x = 1', 'string]] .. x', 'local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)'])
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
silent! execute "normal! e"
redraw
call add(g:r, Where())
call cursor(2, 1)
redraw
call add(g:r, Where())
set hls | let @/ = ']]'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'ng', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[x', 'x]] print(x)', 'local s = [[long', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1', 'local s = [[long', 'string]] .. x', 'print(''a'', 42, y)', '-- only a comment'])
let g:r = []
normal! gg0
call cursor(7, 1)
redraw
call add(g:r, Where())
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nu
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', '--[[ a block', 'comment ]] x = 1', 'y = [[', '', 'three 42]]'])
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw
call add(g:r, Where())
set hls | let @/ = 'l'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nu
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]] .. x', '-- only a comment', 'local s = [[long', '--[[ a block', 'comment ]] x = 1', 'local x = "hello world" -- a comment', 'x = x + 1', 'if x == 10 then y = ''z'' end'])
let g:r = []
normal! gg0
call cursor(5, 30)
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
call cursor(5, 12)
redraw
call add(g:r, Where())
set hls | let @/ = '42'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '4', 20)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[x', 'x]] print(x)', 'x = x + 1', 'if x == 10 then y = ''z'' end', '--[[ a block', 'comment ]] x = 1'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'for i = 1, 100 do print(i) end', '--[[x', 'x]] print(x)', 'y = [[', '', 'three 42]]', 'print(''a'', 42, y)'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 5)
redraw
call add(g:r, Where())
set hls | let @/ = 's'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'ng', 20)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'x = x + 1', 'local s = [[long', 'string]] .. x', 'local f = function(a, b) return a .. "-" .. b end', 'local s = [[long'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(5, 30)
redraw
call add(g:r, Where())
set hls | let @/ = '42'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', '--[[ a block', 'comment ]] x = 1', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
call cursor(4, 1)
redraw
call add(g:r, Where())
set hls | let @/ = 'o'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '4', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set list
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'string]]', 'local s = [[long', 'for i = 1, 100 do print(i) end', '--[[ a block', 'comment ]] x = 1', 'print(''a'', 42, y)'])
let g:r = []
normal! gg0
call cursor(5, 20)
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', 'ng', 20)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set nowrap
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]] .. x', 'y = [[', '', 'three 42]]', 'local x = "hello world" -- a comment', 'x = x + 1', 'print(''a'', 42, y)', '-- only a comment', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
call cursor(4, 20)
redraw
call add(g:r, Where())
set hls | let @/ = 'l'
hi M1 cterm=underline gui=underline
call matchadd('M1', 'x', 0)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'local s = [[long', 'string]] .. x', '-- only a comment', 'for i = 1, 100 do print(i) end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(1, 5)
redraw
call add(g:r, Where())
call cursor(6, 2)
redraw
call add(g:r, Where())
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '4', 20)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[ a block', 'comment ]] x = 1', '-- only a comment', 'local s = [[long', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
set hls | let @/ = '42'
hi M1 cterm=underline gui=underline
call matchadd('M1', '4', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nv
set cul
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'if x == 10 then y = ''z'' end', '--[[ a block', 'comment ]] x = 1'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(3, 5)
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
set hls | let @/ = 's'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', '--[[ a block', 'comment ]] x = 1'])
let g:r = []
normal! gg0
call cursor(2, 12)
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
call cursor(2, 30)
redraw
call add(g:r, Where())
set hls | let @/ = 'x'
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'local s = [[long', 'string]] .. x', 'print(''a'', 42, y)'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', 'o', 20)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', '--[[ a block', 'comment ]] x = 1', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', '--[[x', 'x]] print(x)', '-- only a comment', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(4, 2)
redraw
call add(g:r, Where())
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'a b', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', '--[[ a block', 'comment ]] x = 1'])
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw
call add(g:r, Where())
set hls | let @/ = '\[\['
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '4', 0)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = [[', '', 'three 42]]', 'string]]', '--[[x', 'x]] print(x)'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
call cursor(3, 1)
redraw
call add(g:r, Where())
call cursor(4, 2)
redraw
call add(g:r, Where())
set hls | let @/ = '42'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]] .. x', 'print(''a'', 42, y)', '--[[ a block', 'comment ]] x = 1', 'if x == 10 then y = ''z'' end', 'string]]', 'local x = "hello world" -- a comment'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw
call add(g:r, Where())
call cursor(1, 30)
redraw
call add(g:r, Where())
call cursor(3, 12)
redraw
call add(g:r, Where())
set hls | let @/ = 'l'
hi M1 cterm=underline gui=underline
call matchadd('M1', '4', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set nowrap
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'string]]', 'local s = [[long', 'string]] .. x', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(2, 12)
redraw
call add(g:r, Where())
silent! execute "normal! ll"
redraw
call add(g:r, Where())
silent! execute "normal! 2w"
redraw
call add(g:r, Where())
set hls | let @/ = 'o'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'x', 20)
call feedkeys('vjl', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'y = [[', '', 'three 42]]', 'local s = [[long', 'print(''a'', 42, y)'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(4, 5)
redraw
call add(g:r, Where())
call cursor(1, 1)
redraw
call add(g:r, Where())
call cursor(4, 2)
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
set hls | let @/ = '42'
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = [[', '', 'three 42]]', 'return { name = "n", n = 3 }', '--[[x', 'x]] print(x)', 'x = x + 1', 'local s = [[long', 'string]]', 'if x == 10 then y = ''z'' end'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
silent! execute "normal! ll"
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '4', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', '--[[ a block', 'comment ]] x = 1'])
let g:r = []
normal! gg0
call cursor(3, 2)
redraw
call add(g:r, Where())
set hls | let @/ = 's'
hi M1 cterm=underline gui=underline
call matchadd('M1', 'o', 10)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set list
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'string]]', '--[[x', 'x]] print(x)', '-- only a comment'])
let g:r = []
normal! gg0
call cursor(1, 20)
redraw
call add(g:r, Where())
call cursor(5, 2)
redraw
call add(g:r, Where())
set hls | let @/ = 's'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=nvic
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'x = x + 1', 'local x = "hello world" -- a comment', 'local s = [[long', 'string]] .. x', 'return { name = "n", n = 3 }', 'local s = [[long', '--[[ a block', 'comment ]] x = 1'])
let g:r = []
normal! gg0
call cursor(9, 2)
redraw
call add(g:r, Where())
silent! execute "normal! $"
redraw
call add(g:r, Where())
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'a b', 0)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=n
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = [[', '', 'three 42]]', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment', 'return { name = "n", n = 3 }'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(6, 20)
redraw
call add(g:r, Where())
silent! execute "normal! w"
redraw
call add(g:r, Where())
hi M1 cterm=underline gui=underline
call matchadd('M1', 'ng', 10)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=n
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[x', 'x]] print(x)', 'y = [[', '', 'three 42]]', 'return { name = "n", n = 3 }', 'x = x + 1', 'local s = [[long', 'local f = function(a, b) return a .. "-" .. b end'])
let g:r = []
normal! gg0
silent! execute "normal! fx"
redraw
call add(g:r, Where())
silent! execute "normal! $"
redraw
call add(g:r, Where())
silent! execute "normal! b"
redraw
call add(g:r, Where())
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nvic
set nowrap
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local x = "hello world" -- a comment', 'string]]', 'local s = [[long', 'string]] .. x', 'local s = [[long', 'return { name = "n", n = 3 }'])
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw
call add(g:r, Where())
call cursor(7, 1)
redraw
call add(g:r, Where())
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '4', 10)
call feedkeys('vjl', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'return { name = "n", n = 3 }', '-- only a comment', 'y = [[', '', '--[[ a block', 'comment ]] x = 1', 'three 42]]'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(8, 2)
redraw
call add(g:r, Where())
set hls | let @/ = '\[\['
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', '--[[ a block', 'comment ]] x = 1', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 14
let g:r = []
normal! gg0
silent! execute "normal! e"
redraw
call add(g:r, Where())
call cursor(3, 5)
redraw
call add(g:r, Where())
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '4', 0)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set cul
set lcs=conceal:~
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[x', 'x]] print(x)', 'local x = "hello world" -- a comment', 'local s = [[long', 'string]] .. x', 'if x == 10 then y = ''z'' end', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end'])
let g:r = []
normal! gg0
call cursor(3, 1)
redraw
call add(g:r, Where())
call cursor(8, 5)
redraw
call add(g:r, Where())
set hls | let @/ = '\[\['
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', '--[[ a block', 'y = [[', '', 'three 42]]', 'comment ]] x = 1'])
vsplit
vertical resize 24
let g:r = []
normal! gg0
call cursor(6, 20)
redraw
call add(g:r, Where())
silent! execute "normal! f,"
redraw
call add(g:r, Where())
call cursor(6, 5)
redraw
call add(g:r, Where())
silent! execute "normal! j"
redraw
call add(g:r, Where())
set hls | let @/ = 'x'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=1
set cocu=
set nu
set bri
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[ a block', 'comment ]] x = 1', 'for i = 1, 100 do print(i) end', 'x = x + 1', 'string]]', 'local s = [[long', 'string]] .. x', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
vsplit
vertical resize 40
let g:r = []
normal! gg0
call cursor(2, 30)
redraw
call add(g:r, Where())
call cursor(2, 5)
redraw
call add(g:r, Where())
set hls | let @/ = '\[\['
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '4', 20)
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=
set nu
set cul
set lbr
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', '--[[x', 'x]] print(x)', '--[[ a block', 'comment ]] x = 1', 'string]]', 'print(''a'', 42, y)'])
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw
call add(g:r, Where())
silent! execute "normal! gj"
redraw
call add(g:r, Where())
set hls | let @/ = '42'
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=3
set cocu=nv
set lcs=conceal:#
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]] .. x', 'local x = "hello world" -- a comment', '--[[ a block', 'comment ]] x = 1'])
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw
call add(g:r, Where())
call cursor(5, 1)
redraw
call add(g:r, Where())
call cursor(4, 2)
redraw
call add(g:r, Where())
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=n
set nu
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = [[long', 'string]] .. x', 'for i = 1, 100 do print(i) end'])
let g:r = []
normal! gg0
call cursor(1, 2)
redraw
call add(g:r, Where())
call cursor(2, 5)
redraw
call add(g:r, Where())
call cursor(1, 5)
redraw
call add(g:r, Where())
set hls | let @/ = '\[\['
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = "ab"', 'z = 1'])
call cursor(1, 8)
call feedkeys("vj", 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = "ab"', 'z = 1'])
call cursor(1, 1)
call feedkeys("v$", 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = "ab"', 'z = 1'])
call cursor(1, 8)
call feedkeys("v$", 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(z) -- cc', 'z = 1'])
call cursor(1, 11)
call feedkeys("vj", 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['z = 1', 'print(z) -- cc'])
call cursor(1, 1)
call feedkeys("vjfc", 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['z = 1', 'print(z) -- cc'])
call cursor(1, 1)
call feedkeys("vj$", 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(z) -- cc', 'print(z) -- cc', 'z'])
call cursor(1, 11)
call feedkeys("vjj", 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set cole=1
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(z) -- cc', 'z = 1'])
call cursor(1, 11)
call feedkeys("vj", 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set cole=3
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = "ab"', 'z = 1'])
call cursor(1, 8)
call feedkeys("vj", 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set cul
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(z) -- cc', 'z = 1'])
call cursor(1, 11)
call feedkeys("vj", 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abcdefghij = 1-- c', 'z = 1'])
vsplit
vertical resize 14
call cursor(1, 16)
call feedkeys("vj", 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abcdefghijk = 1-- c', 'z = 1'])
vsplit
vertical resize 14
call cursor(1, 17)
call feedkeys("vj", 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set nowrap
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abcdefghij = 1-- c', 'z = 1'])
vsplit
vertical resize 14
call cursor(1, 16)
call feedkeys("vj", 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['abcdefghijklm-- c', 'z = 1'])
vsplit
vertical resize 14
call cursor(1, 15)
call feedkeys("vj", 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(z) -- cc', 'print(z) -- cc', 'z'])
call cursor(1, 11)
call feedkeys("\<C-v>j$", 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(z)    -- cc', 'z = 1'])
call cursor(1, 13)
call feedkeys("vj", 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['--[[x', 'x]] print(x)', 'z'])
vsplit
vertical resize 5
call cursor(1, 5)
call feedkeys("vj", 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cole=2
set cocu=nv
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab --[[x', 'x]] print(x)'])
vsplit
vertical resize 2
call cursor(1, 4)
call feedkeys("vj", 'xt')
redraw!
let g:d = Win()
echo g:d
