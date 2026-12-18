set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /["']/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', '-- only a comment', 'print(''a'', 42, y)'])
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }'])
hi M2 ctermbg=4 guibg=Blue
2match M2 /l/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', '-- only a comment', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end'])
set hls | let @/ = '--.*'
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end', 'x = x + 1', '-- only a comment'])
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'local', -1)
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'x = x + 1'])
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = 'a'
hi M1 ctermfg=1 guifg=Red
match M1 /\<x\>/
hi M2 ctermbg=4 guibg=Blue
2match M2 /local/
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end'])
set hls | let @/ = '--.*'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', 'end', 10)
hi M2 ctermbg=4 guibg=Blue
2match M2 /["']/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end'])
hi clear Search | hi Search cterm=underline gui=underline
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = 'end'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /n/
hi M2 guibg=Blue
2match M2 /end/
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end'])
hi clear Search | hi Search ctermfg=1 guifg=Red
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'end'
hi M1 ctermfg=1 guifg=Red
match M1 /local/
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /--.*/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', '-- only a comment', 'return { name = "n", n = 3 }', 'x = x + 1'])
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '--.*'
call cursor(5, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)'])
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
hi CurSearch guibg=Blue
set hls | let @/ = 'l'
hi M1 guibg=Blue
call matchadd('M1', 'o', 20)
hi M2 cterm=underline gui=underline
2match M2 /a/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
set hls | let @/ = 'local'
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /--.*/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end'])
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = '["'']'
hi M1 ctermbg=4 guibg=Blue
match M1 /end/
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /o/
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1'])
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '["'']', 10)
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', '-- only a comment', 'local x = "hello world" -- a comment'])
set hls | let @/ = '["'']'
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /end/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'x = x + 1', 'if x == 10 then y = ''z'' end'])
set hls | let @/ = 'l'
hi M1 guibg=Blue
call matchadd('M1', 'a', 10)
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'for i = 1, 100 do print(i) end'])
hi M2 ctermfg=1 guifg=Red
2match M2 /end/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }', '-- only a comment'])
hi clear Search | hi Search guibg=Blue
set hls | let @/ = '\<x\>'
hi M1 ctermfg=1 guifg=Red
match M1 /["']/
call cursor(3, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }'])
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = 'local'
hi M1 ctermbg=4 guibg=Blue
match M1 /o/
hi M2 guibg=Blue
2match M2 /--.*/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)'])
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = 'o'
call cursor(3, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi clear Search | hi Search guibg=Blue
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'o'
hi M1 ctermfg=1 guifg=Red
match M1 /o/
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
hi CurSearch ctermbg=4 guibg=Blue
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '--.*', -1)
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }'])
call cursor(4, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end'])
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /--.*/
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set nu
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
call setline(1, ['-- only a comment', 'print(''a'', 42, y)'])
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'n', 10)
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }'])
hi M1 cterm=reverse gui=reverse
match M1 /a/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', '-- only a comment', 'for i = 1, 100 do print(i) end'])
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call cursor(4, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', '-- only a comment'])
hi clear Search | hi Search guibg=Blue
set hls | let @/ = '["'']'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', 'end', 0)
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'x = x + 1'])
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', '-- only a comment', 'x = x + 1', 'return { name = "n", n = 3 }'])
set hls | let @/ = 'o'
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'x = x + 1', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment'])
hi clear Search | hi Search ctermfg=1 guifg=Red
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = 'o'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /end/
hi M2 ctermbg=4 guibg=Blue
2match M2 /l/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
hi clear Search | hi Search guibg=Blue
hi CurSearch cterm=underline gui=underline
set hls | let @/ = '["'']'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'end', 10)
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment'])
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = '1'
call cursor(3, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', '-- only a comment', 'x = x + 1'])
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermbg=4 guibg=Blue
hi M1 ctermfg=1 guifg=Red
match M1 /--.*/
call cursor(3, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment', 'x = x + 1'])
hi clear Search | hi Search guibg=Blue
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /["']/
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi CurSearch ctermfg=1 guifg=Red
hi M1 ctermfg=1 guifg=Red
match M1 /n/
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /--.*/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = '["'']'
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'x = x + 1', 'print(''a'', 42, y)'])
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '--.*'
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /local/
call cursor(3, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end'])
hi clear Search | hi Search cterm=reverse gui=reverse
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 ctermbg=4 guibg=Blue
match M1 /\<x\>/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end'])
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = '\<x\>'
call cursor(4, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'for i = 1, 100 do print(i) end'])
hi M1 guibg=Blue
call matchadd('M1', 'a', 0)
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end'])
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1', 'return { name = "n", n = 3 }', '-- only a comment'])
set hls | let @/ = 'n'
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', '-- only a comment', 'for i = 1, 100 do print(i) end'])
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'o', 20)
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '\<x\>', -1)
hi M2 cterm=underline gui=underline
2match M2 /["']/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M1 guibg=Blue
call matchadd('M1', '--.*', 20)
hi M2 cterm=underline gui=underline
2match M2 /end/
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '["'']'
hi M2 cterm=reverse gui=reverse
2match M2 /local/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'return { name = "n", n = 3 }'])
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = 'n'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /--.*/
hi M2 ctermfg=1 guifg=Red
2match M2 /a/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'x = x + 1', 'return { name = "n", n = 3 }'])
hi M2 ctermfg=1 guifg=Red
2match M2 /["']/
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = 'a'
hi M1 cterm=reverse gui=reverse
match M1 /["']/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi M1 guibg=Blue
call matchadd('M1', 'local', -1)
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end'])
hi clear Search | hi Search guibg=Blue
call cursor(4, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', '-- only a comment', 'local x = "hello world" -- a comment'])
hi clear Search | hi Search guibg=Blue
hi CurSearch cterm=underline gui=underline
set hls | let @/ = 'o'
hi M2 cterm=underline gui=underline
2match M2 /l/
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', '-- only a comment', 'x = x + 1'])
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'o'
hi M2 cterm=reverse gui=reverse
2match M2 /\<x\>/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'print(''a'', 42, y)'])
set hls | let @/ = 'l'
hi M1 ctermbg=4 guibg=Blue
match M1 /end/
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)'])
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = 'l'
hi M1 ctermfg=1 guifg=Red
match M1 /1/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'x = x + 1'])
hi M1 guibg=Blue
match M1 /end/
hi M2 ctermbg=4 guibg=Blue
2match M2 /["']/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end'])
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch cterm=underline gui=underline
hi M1 cterm=reverse gui=reverse
call matchadd('M1', '--.*', 10)
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'for i = 1, 100 do print(i) end'])
hi M1 ctermfg=1 guifg=Red
match M1 /1/
hi M2 ctermbg=4 guibg=Blue
2match M2 /\<x\>/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'x = x + 1', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }'])
set hls | let @/ = '--.*'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', '1', 0)
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M1 cterm=underline gui=underline
call matchadd('M1', '\<x\>', 10)
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = '1'
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi M1 guibg=Blue
match M1 /a/
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'x = x + 1', '-- only a comment'])
hi CurSearch ctermfg=1 guifg=Red
hi M1 cterm=underline gui=underline
match M1 /o/
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'l'
call cursor(3, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end'])
set hls | let @/ = 'local'
hi M1 ctermbg=4 guibg=Blue
match M1 /\<x\>/
call cursor(4, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end'])
hi clear Search | hi Search ctermfg=1 guifg=Red
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'local'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /local/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', '-- only a comment', 'x = x + 1'])
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'n'
hi M1 guibg=Blue
match M1 /["']/
hi M2 ctermbg=4 guibg=Blue
2match M2 /["']/
call cursor(4, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'x = x + 1', 'local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
hi CurSearch cterm=underline gui=underline
set hls | let @/ = 'end'
hi M2 ctermbg=4 guibg=Blue
2match M2 /1/
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end'])
hi clear Search | hi Search cterm=underline gui=underline
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = 'o'
hi M1 cterm=reverse gui=reverse
match M1 /\<x\>/
call cursor(4, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)', '-- only a comment'])
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = 'end'
call cursor(4, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = 'o'
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end'])
hi clear Search | hi Search guibg=Blue
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = 'l'
hi M1 cterm=underline gui=underline
match M1 /end/
call cursor(4, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }'])
hi CurSearch ctermfg=1 guifg=Red
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end'])
set hls | let @/ = '["'']'
hi M1 cterm=underline gui=underline
match M1 /l/
call cursor(4, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
set hls | let @/ = '\<x\>'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', '1', 0)
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment'])
hi clear Search | hi Search guibg=Blue
hi M1 cterm=underline gui=underline
match M1 /local/
hi M2 guibg=Blue
2match M2 /["']/
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = 'a'
hi M1 guibg=Blue
call matchadd('M1', 'end', 20)
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end'])
hi M1 cterm=reverse gui=reverse
call matchadd('M1', 'local', -1)
hi M2 cterm=reverse gui=reverse
2match M2 /local/
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end'])
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch cterm=underline gui=underline
set hls | let @/ = 'l'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', 'end', 20)
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end'])
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = 'o'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /1/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = '["'']'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '1', 20)
hi M2 guibg=Blue
2match M2 /1/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end'])
hi clear Search | hi Search guibg=Blue
set hls | let @/ = 'local'
call cursor(4, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = 'l'
hi M1 guibg=Blue
match M1 /--.*/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'x = x + 1'])
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', '--.*', 0)
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /end/
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end'])
set hls | let @/ = 'end'
hi M1 ctermfg=1 guifg=Red
match M1 /\<x\>/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', '-- only a comment', 'if x == 10 then y = ''z'' end'])
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = 'l'
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end'])
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = '["'']'
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'x = x + 1', '-- only a comment'])
hi clear Search | hi Search ctermbg=4 guibg=Blue
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
set hls | let @/ = '--.*'
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'x = x + 1', 'if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment'])
call cursor(4, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', '-- only a comment'])
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'a'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '["'']', 20)
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'local x = "hello world" -- a comment'])
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = '--.*'
hi M1 ctermbg=4 guibg=Blue
match M1 /o/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }'])
hi CurSearch ctermfg=1 guifg=Red
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'local', 10)
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment'])
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M2 ctermfg=1 guifg=Red
2match M2 /a/
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end'])
set hls | let @/ = 'local'
hi M1 cterm=underline gui=underline
match M1 /1/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set nu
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
call setline(1, ['for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = 'local'
hi M1 cterm=reverse gui=reverse
match M1 /end/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '["'']'
hi M1 ctermfg=1 guifg=Red
match M1 /n/
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /\<x\>/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1', 'return { name = "n", n = 3 }'])
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M2 ctermbg=4 guibg=Blue
2match M2 /["']/
call cursor(3, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = 'o'
hi M1 cterm=underline gui=underline
call matchadd('M1', 'local', -1)
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', 'x = x + 1'])
set hls | let @/ = 'a'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '\<x\>', 10)
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = 'a'
hi M2 guibg=Blue
2match M2 /1/
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = 'end'
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end'])
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /n/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'n', 0)
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /o/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'x = x + 1'])
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
hi CurSearch cterm=underline gui=underline
set hls | let @/ = 'local'
hi M1 cterm=underline gui=underline
call matchadd('M1', '1', 0)
call cursor(5, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'x = x + 1', 'print(''a'', 42, y)'])
set hls | let @/ = 'l'
hi M2 guibg=Blue
2match M2 /1/
call cursor(5, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi M1 guibg=Blue
match M1 /["']/
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /l/
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'x = x + 1', 'print(''a'', 42, y)'])
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'x = x + 1', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end'])
call cursor(4, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'return { name = "n", n = 3 }'])
set hls | let @/ = '1'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /n/
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1', '-- only a comment'])
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end'])
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = 'local'
hi M1 ctermbg=4 guibg=Blue
match M1 /\<x\>/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', '-- only a comment', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)'])
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = 'local'
hi M2 guibg=Blue
2match M2 /["']/
call cursor(4, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end'])
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = 'end'
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', '-- only a comment', 'if x == 10 then y = ''z'' end'])
set hls | let @/ = 'o'
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }'])
set hls | let @/ = 'n'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /end/
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end'])
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /["']/
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end', '-- only a comment', 'print(''a'', 42, y)'])
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'n'
hi M1 cterm=underline gui=underline
call matchadd('M1', '1', 0)
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /\<x\>/
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = '\<x\>'
hi M1 guibg=Blue
call matchadd('M1', 'end', 20)
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
set hls | let @/ = 'end'
hi M1 ctermbg=4 guibg=Blue
match M1 /--.*/
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = 'l'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', 'n', 0)
call cursor(3, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', '-- only a comment'])
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'l'
hi M1 guibg=Blue
call matchadd('M1', '["'']', 0)
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', '-- only a comment'])
set hls | let @/ = 'l'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /["']/
hi M2 cterm=reverse gui=reverse
2match M2 /end/
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end'])
set hls | let @/ = '1'
hi M1 ctermfg=1 guifg=Red
match M1 /a/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
set hls | let @/ = 'end'
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'x = x + 1'])
set hls | let @/ = 'end'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /--.*/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', '-- only a comment', 'if x == 10 then y = ''z'' end'])
hi clear Search | hi Search cterm=reverse gui=reverse
hi CurSearch guibg=Blue
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'local x = "hello world" -- a comment', 'x = x + 1'])
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = '["'']'
hi M1 ctermfg=1 guifg=Red
match M1 /a/
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = '["'']'
hi M1 cterm=underline gui=underline
match M1 /--.*/
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'local f = function(a, b) return a .. "-" .. b end'])
hi clear Search | hi Search cterm=reverse gui=reverse
hi CurSearch guibg=Blue
hi M1 cterm=reverse gui=reverse
match M1 /["']/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }'])
set hls | let @/ = 'local'
hi M1 ctermfg=1 guifg=Red
match M1 /o/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', '-- only a comment', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = '["'']'
call cursor(3, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = 'a'
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /["']/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'x = x + 1', 'print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = '1'
hi M1 guibg=Blue
match M1 /a/
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end'])
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /1/
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /a/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'o'
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'x = x + 1', '-- only a comment', 'return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end'])
set hls | let @/ = 'n'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'n', 20)
call cursor(5, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '1'
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /1/
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'print(''a'', 42, y)'])
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'l'
hi M2 cterm=reverse gui=reverse
2match M2 /["']/
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end'])
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = 'end'
hi M1 cterm=reverse gui=reverse
match M1 /1/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)'])
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '["'']'
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /a/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', '-- only a comment'])
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = 'local'
hi M1 cterm=underline gui=underline
match M1 /a/
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /--.*/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'l', 0)
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end'])
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'if x == 10 then y = ''z'' end'])
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'x = x + 1', 'return { name = "n", n = 3 }', '-- only a comment'])
hi CurSearch ctermbg=4 guibg=Blue
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /\<x\>/
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment', 'x = x + 1'])
hi clear Search | hi Search cterm=reverse gui=reverse
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '--.*', 10)
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'x = x + 1', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)'])
set hls | let @/ = 'l'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'a', -1)
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = 'o'
hi M2 cterm=underline gui=underline
2match M2 /local/
call cursor(3, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment'])
hi CurSearch ctermbg=4 guibg=Blue
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment'])
hi clear Search | hi Search guibg=Blue
hi M1 ctermbg=4 guibg=Blue
match M1 /1/
call cursor(4, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
set hls | let @/ = 'a'
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
hi clear Search | hi Search ctermfg=1 guifg=Red
hi CurSearch cterm=underline gui=underline
set hls | let @/ = 'local'
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1'])
hi clear Search | hi Search cterm=underline gui=underline
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = 'n'
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end'])
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'l', 0)
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'return { name = "n", n = 3 }', '-- only a comment', 'if x == 10 then y = ''z'' end'])
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = 'l'
hi M1 ctermfg=1 guifg=Red
match M1 /local/
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /end/
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', '-- only a comment'])
call cursor(4, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'x = x + 1'])
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /o/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end'])
set hls | let @/ = 'end'
hi M2 cterm=underline gui=underline
2match M2 /\<x\>/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', '-- only a comment'])
hi M1 cterm=reverse gui=reverse
match M1 /a/
hi M2 guibg=Blue
2match M2 /local/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi CurSearch cterm=underline gui=underline
set hls | let @/ = '--.*'
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', '-- only a comment'])
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = '1'
hi M1 ctermbg=4 guibg=Blue
match M1 /o/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'x = x + 1'])
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = 'n'
hi M1 cterm=reverse gui=reverse
match M1 /["']/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = '1'
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /\<x\>/
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment'])
hi CurSearch cterm=underline gui=underline
set hls | let @/ = 'end'
hi M1 cterm=underline gui=underline
call matchadd('M1', 'end', -1)
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment', 'for i = 1, 100 do print(i) end'])
set hls | let @/ = 'n'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /1/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', 'x = x + 1'])
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = '--.*'
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'x = x + 1'])
set hls | let @/ = '--.*'
hi M1 ctermfg=1 guifg=Red
match M1 /a/
hi M2 guibg=Blue
2match M2 /--.*/
call cursor(4, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', 'o', 0)
hi M2 cterm=reverse gui=reverse
2match M2 /a/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }'])
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = '--.*'
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = '\<x\>'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', '--.*', 0)
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'x = x + 1', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)'])
hi clear Search | hi Search cterm=reverse gui=reverse
hi CurSearch guibg=Blue
set hls | let @/ = 'end'
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment'])
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = '1'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', '\<x\>', 20)
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
set hls | let @/ = '\<x\>'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '1', -1)
hi M2 guibg=Blue
2match M2 /["']/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', '-- only a comment'])
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = 'n'
hi M1 cterm=reverse gui=reverse
match M1 /local/
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', '-- only a comment'])
hi clear Search | hi Search guibg=Blue
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = 'n'
hi M2 ctermfg=1 guifg=Red
2match M2 /n/
call cursor(4, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }'])
set hls | let @/ = 'l'
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /--.*/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', '-- only a comment'])
set hls | let @/ = 'n'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /a/
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'n'
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'local x = "hello world" -- a comment'])
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end'])
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'a'
hi M1 ctermbg=4 guibg=Blue
match M1 /--.*/
call cursor(4, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end'])
hi M1 cterm=underline gui=underline
call matchadd('M1', '["'']', 0)
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /\<x\>/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment', 'local x = "hello world" -- a comment'])
set hls | let @/ = 'local'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', 'l', 20)
call cursor(5, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = 'o'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', 'local', 20)
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'x = x + 1', '-- only a comment', 'local x = "hello world" -- a comment'])
set hls | let @/ = '["'']'
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }'])
set hls | let @/ = '--.*'
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }'])
set hls | let @/ = '["'']'
hi M2 guibg=Blue
2match M2 /["']/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'x = x + 1'])
hi CurSearch guibg=Blue
set hls | let @/ = '--.*'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /--.*/
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'print(''a'', 42, y)'])
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'a'
hi M2 cterm=reverse gui=reverse
2match M2 /end/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end'])
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'end', 20)
call cursor(4, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end'])
set hls | let @/ = 'l'
hi M1 cterm=reverse gui=reverse
match M1 /end/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment'])
hi clear Search | hi Search guibg=Blue
hi CurSearch cterm=underline gui=underline
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /\<x\>/
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /\<x\>/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'print(''a'', 42, y)'])
hi clear Search | hi Search guibg=Blue
set hls | let @/ = 'n'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', 'l', 10)
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)'])
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = '1'
hi M1 ctermbg=4 guibg=Blue
match M1 /end/
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /1/
call cursor(3, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end'])
hi M1 ctermbg=4 guibg=Blue
match M1 /end/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', '-- only a comment', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = 'local'
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1'])
hi clear Search | hi Search cterm=underline gui=underline
hi CurSearch ctermfg=1 guifg=Red
hi M1 cterm=underline gui=underline
match M1 /["']/
hi M2 cterm=reverse gui=reverse
2match M2 /o/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end'])
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = '--.*'
hi M2 ctermfg=1 guifg=Red
2match M2 /n/
call cursor(1, 12)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', 'x = x + 1'])
hi CurSearch cterm=underline gui=underline
call cursor(4, 1)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'x = x + 1', 'local x = "hello world" -- a comment'])
set hls | let @/ = '["'']'
hi M2 guibg=Blue
2match M2 /l/
call cursor(3, 12)
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }'])
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch cterm=reverse gui=reverse
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '--.*', 20)
call cursor(1, 12)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment'])
set hls | let @/ = '\<x\>'
hi M2 cterm=reverse gui=reverse
2match M2 /end/
call cursor(4, 2)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'x = x + 1', 'if x == 10 then y = ''z'' end'])
hi clear Search | hi Search ctermfg=1 guifg=Red
hi CurSearch guibg=Blue
set hls | let @/ = 'end'
hi M1 cterm=underline gui=underline
match M1 /\<x\>/
call cursor(1, 5)
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)'])
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = 'l'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', '1', 0)
call cursor(1, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end'])
hi clear Search | hi Search cterm=underline gui=underline
hi M2 ctermfg=1 guifg=Red
2match M2 /a/
call cursor(1, 20)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end'])
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M1 ctermbg=4 guibg=Blue
match M1 /["']/
call cursor(2, 5)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', '-- only a comment'])
set hls | let @/ = 'a'
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /n/
call cursor(1, 20)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end', '-- only a comment'])
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
hi CurSearch cterm=underline gui=underline
set hls | let @/ = 'local'
hi M1 guibg=Blue
call matchadd('M1', 'a', 0)
call cursor(2, 2)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)', '-- only a comment', 'x = x + 1'])
set hls | let @/ = 'n'
call cursor(1, 12)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment'])
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = '\<x\>'
hi M1 cterm=reverse gui=reverse
match M1 /end/
call cursor(2, 2)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', '-- only a comment', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end'])
set hls | let @/ = '1'
call cursor(2, 12)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local x = "hello world" -- a comment'])
hi CurSearch cterm=underline gui=underline
call cursor(1, 1)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 ctermfg=1 guifg=Red
match M1 /o/
hi M2 ctermbg=4 guibg=Blue
2match M2 /o/
call cursor(1, 20)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'x = x + 1'])
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = 'o'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'end', 10)
call cursor(2, 20)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
hi clear Search | hi Search guibg=Blue
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call cursor(1, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', '-- only a comment', 'x = x + 1', 'local x = "hello world" -- a comment'])
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M1 cterm=underline gui=underline
call matchadd('M1', 'n', 20)
call cursor(4, 5)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M2 cterm=underline gui=underline
2match M2 /l/
call cursor(1, 5)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'x = x + 1', 'print(''a'', 42, y)', '-- only a comment'])
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = 'end'
call cursor(4, 2)
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment'])
set hls | let @/ = 'end'
call cursor(2, 2)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', '-- only a comment'])
set hls | let @/ = 'a'
hi M1 ctermbg=4 guibg=Blue
match M1 /n/
call cursor(4, 20)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = '1'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /a/
call cursor(2, 2)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '\<x\>', 0)
call cursor(2, 20)
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment'])
set hls | let @/ = 'a'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '\<x\>', -1)
call cursor(4, 5)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', '-- only a comment'])
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /\<x\>/
call cursor(2, 5)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
set hls | let @/ = '--.*'
call cursor(1, 12)
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'x = x + 1'])
call cursor(2, 2)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'x = x + 1', 'return { name = "n", n = 3 }'])
hi clear Search | hi Search cterm=underline gui=underline
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /1/
call cursor(1, 20)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment'])
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = 'end'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '1', 0)
call cursor(4, 5)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)'])
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = '1'
hi M1 ctermfg=1 guifg=Red
match M1 /o/
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /n/
call cursor(3, 20)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }'])
set hls | let @/ = 'local'
hi M2 ctermfg=1 guifg=Red
2match M2 /["']/
call cursor(3, 2)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment'])
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = '--.*'
hi M1 guibg=Blue
match M1 /local/
call cursor(2, 1)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = 'a'
hi M2 guibg=Blue
2match M2 /["']/
call cursor(2, 5)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment'])
hi CurSearch ctermbg=4 guibg=Blue
hi M1 ctermfg=1 guifg=Red
match M1 /local/
call cursor(1, 12)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', '-- only a comment'])
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /end/
hi M2 cterm=underline gui=underline
2match M2 /["']/
call cursor(2, 20)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment'])
hi M1 guibg=Blue
call matchadd('M1', 'n', -1)
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /\<x\>/
call cursor(1, 12)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', 'x = x + 1'])
hi clear Search | hi Search guibg=Blue
set hls | let @/ = 'o'
hi M1 guibg=Blue
match M1 /n/
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /--.*/
call cursor(1, 20)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end'])
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /--.*/
call cursor(3, 5)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', '-- only a comment', 'x = x + 1', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment'])
set hls | let @/ = 'end'
hi M2 ctermbg=4 guibg=Blue
2match M2 /1/
call cursor(2, 12)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', '-- only a comment'])
hi CurSearch guibg=Blue
set hls | let @/ = 'local'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /end/
call cursor(2, 2)
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end'])
set hls | let @/ = 'a'
hi M2 cterm=reverse gui=reverse
2match M2 /n/
call cursor(1, 5)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', '-- only a comment', 'x = x + 1', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)'])
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
hi CurSearch cterm=underline gui=underline
set hls | let @/ = 'end'
hi M1 cterm=underline gui=underline
match M1 /local/
call cursor(2, 2)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1'])
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = '1'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'end', 0)
call cursor(1, 1)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'x = x + 1', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)'])
hi clear Search | hi Search cterm=underline gui=underline
hi CurSearch ctermbg=4 guibg=Blue
hi M1 guibg=Blue
match M1 /o/
call cursor(1, 12)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'print(''a'', 42, y)', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }'])
hi clear Search | hi Search guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = 'end'
call cursor(1, 5)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end'])
hi clear Search | hi Search guibg=Blue
call cursor(4, 20)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = '\<x\>'
call cursor(1, 5)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end'])
hi clear Search | hi Search ctermfg=1 guifg=Red
hi M2 ctermbg=4 guibg=Blue
2match M2 /--.*/
call cursor(1, 1)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)'])
hi clear Search | hi Search guibg=Blue
set hls | let @/ = 'o'
hi M1 cterm=underline gui=underline
match M1 /end/
call cursor(3, 1)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment', 'if x == 10 then y = ''z'' end', 'x = x + 1', 'for i = 1, 100 do print(i) end'])
hi clear Search | hi Search guibg=Blue
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /n/
hi M2 ctermfg=1 guifg=Red
2match M2 /--.*/
call cursor(5, 5)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'x = x + 1', 'local x = "hello world" -- a comment'])
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'n'
hi M2 guibg=Blue
2match M2 /n/
call cursor(1, 5)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = 'l'
call cursor(2, 12)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', 'x = x + 1'])
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch guibg=Blue
set hls | let @/ = '1'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'end', -1)
call cursor(3, 12)
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = 'l'
hi M1 cterm=underline gui=underline
match M1 /\<x\>/
hi M2 cterm=underline gui=underline
2match M2 /--.*/
call cursor(1, 20)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end', '-- only a comment'])
set hls | let @/ = '--.*'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /["']/
call cursor(2, 1)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
set hls | let @/ = 'end'
call cursor(1, 5)
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'end'
call cursor(1, 12)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'local x = "hello world" -- a comment', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = 'n'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', 'l', 10)
hi M2 cterm=underline gui=underline
2match M2 /\<x\>/
call cursor(5, 1)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'for i = 1, 100 do print(i) end', 'x = x + 1', 'print(''a'', 42, y)'])
set hls | let @/ = 'end'
hi M1 ctermbg=4 guibg=Blue
match M1 /1/
hi M2 ctermfg=1 guifg=Red
2match M2 /\<x\>/
call cursor(3, 12)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'x = x + 1', '-- only a comment', 'local x = "hello world" -- a comment'])
hi clear Search | hi Search cterm=underline gui=underline
call cursor(3, 2)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1'])
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch cterm=reverse gui=reverse
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'n', 10)
call cursor(1, 1)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', '-- only a comment', 'if x == 10 then y = ''z'' end'])
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = 'a'
hi M2 cterm=underline gui=underline
2match M2 /\<x\>/
call cursor(1, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end'])
hi M1 cterm=underline gui=underline
call matchadd('M1', 'local', 20)
call cursor(3, 20)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end'])
set hls | let @/ = 'a'
hi M1 ctermfg=1 guifg=Red
match M1 /o/
hi M2 cterm=reverse gui=reverse
2match M2 /\<x\>/
call cursor(2, 20)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', '-- only a comment', 'return { name = "n", n = 3 }'])
set hls | let @/ = 'o'
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /1/
call cursor(1, 2)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', '-- only a comment', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }'])
set hls | let @/ = '--.*'
call cursor(4, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = 'local'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /l/
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /--.*/
call cursor(2, 5)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end'])
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = '1'
call cursor(1, 2)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', '-- only a comment'])
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = '\<x\>'
hi M1 guibg=Blue
call matchadd('M1', 'local', -1)
call cursor(1, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi M1 ctermfg=1 guifg=Red
match M1 /end/
hi M2 cterm=underline gui=underline
2match M2 /end/
call cursor(1, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'print(''a'', 42, y)', 'x = x + 1', 'return { name = "n", n = 3 }'])
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = '["'']'
call cursor(2, 20)
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }'])
set hls | let @/ = 'l'
call cursor(1, 2)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'x = x + 1', '-- only a comment', 'print(''a'', 42, y)'])
hi CurSearch guibg=Blue
set hls | let @/ = '\<x\>'
hi M1 cterm=reverse gui=reverse
match M1 /n/
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /1/
call cursor(4, 2)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end'])
call cursor(2, 20)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end'])
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'end'
hi M1 cterm=reverse gui=reverse
match M1 /o/
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /["']/
call cursor(2, 2)
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'print(''a'', 42, y)'])
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '1'
hi M1 ctermbg=4 guibg=Blue
match M1 /a/
call cursor(1, 5)
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', '-- only a comment', 'return { name = "n", n = 3 }'])
set hls | let @/ = 'n'
call cursor(1, 5)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end'])
hi CurSearch cterm=reverse gui=reverse
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /n/
call cursor(1, 2)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end'])
set hls | let @/ = 'end'
hi M1 guibg=Blue
match M1 /o/
call cursor(1, 1)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }'])
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue
hi M2 cterm=underline gui=underline
2match M2 /\<x\>/
call cursor(2, 5)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
call cursor(2, 12)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'x = x + 1', 'for i = 1, 100 do print(i) end'])
hi M2 cterm=underline gui=underline
2match M2 /1/
call cursor(2, 20)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /\<x\>/
hi M2 ctermbg=4 guibg=Blue
2match M2 /o/
call cursor(1, 12)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', '-- only a comment', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end'])
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '["'']', -1)
call cursor(3, 20)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'x = x + 1', 'for i = 1, 100 do print(i) end'])
hi clear Search | hi Search guibg=Blue
set hls | let @/ = 'n'
call cursor(1, 20)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment'])
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = 'end'
hi M1 cterm=reverse gui=reverse
match M1 /\<x\>/
call cursor(1, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', '-- only a comment', 'for i = 1, 100 do print(i) end', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end'])
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = '--.*'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', '["'']', 10)
call cursor(4, 2)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'x = x + 1', 'local x = "hello world" -- a comment'])
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'l'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '\<x\>', 0)
call cursor(1, 12)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'local x = "hello world" -- a comment', 'x = x + 1'])
hi M1 guibg=Blue
match M1 /a/
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /local/
call cursor(3, 20)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', '-- only a comment', 'print(''a'', 42, y)'])
set hls | let @/ = '["'']'
call cursor(4, 5)
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = 'n'
hi M1 cterm=underline gui=underline
match M1 /--.*/
hi M2 ctermfg=1 guifg=Red
2match M2 /["']/
call cursor(1, 2)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set nu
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
call setline(1, ['-- only a comment', 'if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', 'x = x + 1', 'local x = "hello world" -- a comment'])
set hls | let @/ = 'a'
call cursor(4, 12)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)', 'x = x + 1'])
set hls | let @/ = '1'
hi M1 guibg=Blue
match M1 /--.*/
hi M2 cterm=reverse gui=reverse
2match M2 /local/
call cursor(1, 5)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1'])
hi clear Search | hi Search cterm=underline gui=underline
hi M1 cterm=underline gui=underline
match M1 /l/
call cursor(2, 5)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)'])
set hls | let @/ = 'o'
call cursor(1, 1)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }'])
set hls | let @/ = 'a'
hi M1 cterm=reverse gui=reverse
match M1 /1/
call cursor(2, 1)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
set hls | let @/ = 'n'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '\<x\>', 10)
hi M2 cterm=underline gui=underline
2match M2 /\<x\>/
call cursor(1, 1)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'x = x + 1'])
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch ctermfg=1 guifg=Red
call cursor(2, 12)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'x = x + 1', 'if x == 10 then y = ''z'' end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 11, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 5, 'hl_group': 'Search', 'priority': 100})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=reverse gui=reverse
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = 'l'
call cursor(3, 1)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', '-- only a comment', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 2, {'end_col': 4, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 9, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 9, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermbg=4 guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue
call cursor(3, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 4, {'end_col': 9, 'hl_group': 'Todo'})
hi H1 guibg=Blue
hi H2 guibg=Blue
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'o'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'n', 0)
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /a/
call cursor(1, 1)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 12, 'hl_group': 'Todo'})
hi H1 guibg=Blue
hi H2 ctermbg=4 guibg=Blue
set hls | let @/ = 'l'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', 'a', 20)
hi M2 cterm=reverse gui=reverse
2match M2 /end/
call cursor(1, 2)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'x = x + 1', 'print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 19, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 6, {'end_col': 7, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 8, 'hl_group': 'Todo', 'priority': 100})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = '["'']'
call cursor(1, 5)
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 12, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 17, 'hl_group': 'H2'})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 cterm=underline gui=underline
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'n', 0)
call cursor(2, 20)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 8, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 14, 'hl_group': 'H1'})
hi H1 cterm=underline gui=underline
hi H2 ctermbg=4 guibg=Blue
hi CurSearch guibg=Blue
set hls | let @/ = '\<x\>'
call cursor(4, 1)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 7, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'local'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', 'local', 10)
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'x = x + 1'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 18, 'hl_group': 'H2'})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search ctermfg=1 guifg=Red
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = '1'
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /local/
call cursor(3, 1)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 17, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=reverse gui=reverse
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'local'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /n/
call cursor(2, 12)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 13, 'hl_group': 'H1'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'n'
hi M2 ctermfg=1 guifg=Red
2match M2 /l/
call cursor(1, 5)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 12, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 7, {'end_col': 17, 'hl_group': 'Todo'})
hi H1 guibg=Blue
hi H2 ctermfg=1 guifg=Red
set hls | let @/ = 'a'
hi M1 guibg=Blue
match M1 /--.*/
call cursor(1, 1)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 1, {'end_col': 6, 'hl_group': 'H1', 'priority': 10})
hi H1 ctermbg=4 guibg=Blue
hi H2 guibg=Blue
hi clear Search | hi Search guibg=Blue
set hls | let @/ = '--.*'
hi M1 guibg=Blue
call matchadd('M1', '["'']', 0)
call cursor(5, 1)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 9, 'hl_group': 'Search'})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=reverse gui=reverse
hi CurSearch cterm=reverse gui=reverse
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', 'n', 10)
call cursor(1, 2)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 14, 'hl_group': 'Search', 'priority': 4096})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 13, 'hl_group': 'Search', 'priority': 10})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 5, {'end_col': 9, 'hl_group': 'H2'})
hi H1 cterm=underline gui=underline
hi H2 guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 cterm=underline gui=underline
match M1 /\<x\>/
call cursor(1, 2)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 18, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 10, 'hl_group': 'H1', 'priority': 4096})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 7, 'hl_group': 'Todo'})
hi H1 cterm=reverse gui=reverse
hi H2 guibg=Blue
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M1 cterm=underline gui=underline
call matchadd('M1', 'o', 20)
call cursor(1, 1)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 9, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 9, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 9, 'hl_group': 'Search'})
hi H1 ctermfg=1 guifg=Red
hi H2 guibg=Blue
set hls | let @/ = 'local'
call cursor(2, 12)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment', 'x = x + 1'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 13, 'hl_group': 'H2', 'priority': 4096})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 6, {'end_col': 9, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 guibg=Blue
set hls | let @/ = 'o'
call cursor(2, 1)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 7, {'end_col': 13, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 9, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 8, 'hl_group': 'Search'})
hi H1 cterm=underline gui=underline
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search cterm=underline gui=underline
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '--.*'
hi M1 guibg=Blue
call matchadd('M1', 'end', 20)
hi M2 ctermfg=1 guifg=Red
2match M2 /end/
call cursor(3, 12)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 4, 5, {'end_col': 12, 'hl_group': 'Search', 'priority': 4096})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 cterm=underline gui=underline
hi CurSearch cterm=underline gui=underline
set hls | let @/ = '\<x\>'
hi M2 ctermfg=1 guifg=Red
2match M2 /["']/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', '-- only a comment', 'return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 12, 'hl_group': 'Search', 'priority': 4096})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=reverse gui=reverse
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '1', -1)
call cursor(4, 2)
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', '-- only a comment', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 6, {'end_col': 17, 'hl_group': 'Todo', 'priority': 0})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'n'
hi M1 cterm=underline gui=underline
match M1 /1/
call cursor(4, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', 'x = x + 1'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 4, 'hl_group': 'H1'})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermfg=1 guifg=Red
hi clear Search | hi Search ctermfg=1 guifg=Red
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /n/
call cursor(3, 2)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 8, {'end_col': 14, 'hl_group': 'Todo', 'priority': 0})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 13, 'hl_group': 'Todo'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = '1'
hi M1 ctermfg=1 guifg=Red
match M1 /l/
hi M2 cterm=reverse gui=reverse
2match M2 /\<x\>/
call cursor(4, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 12, 'hl_group': 'Todo', 'priority': 5000})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 12, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 7, 'hl_group': 'H2'})
hi H1 guibg=Blue
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'local'
hi M1 cterm=reverse gui=reverse
match M1 /end/
hi M2 guibg=Blue
2match M2 /n/
call cursor(1, 2)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 2, 'hl_group': 'Todo'})
hi H1 cterm=underline gui=underline
hi H2 ctermbg=4 guibg=Blue
set hls | let @/ = 'o'
hi M2 guibg=Blue
2match M2 /n/
call cursor(1, 5)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 14, 'hl_group': 'Search'})
hi H1 guibg=Blue
hi H2 cterm=underline gui=underline
set hls | let @/ = 'a'
hi M1 cterm=underline gui=underline
call matchadd('M1', 'local', -1)
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'x = x + 1'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 5, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 15, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 9, 'hl_group': 'Search', 'priority': 0})
hi H1 cterm=underline gui=underline
hi H2 cterm=reverse gui=reverse
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '\<x\>'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '["'']', -1)
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 12, 'hl_group': 'H1'})
hi H1 guibg=Blue
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'local'
hi M1 ctermbg=4 guibg=Blue
match M1 /1/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set nu
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', '-- only a comment', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 4, 6, {'end_col': 12, 'hl_group': 'Todo', 'priority': 10})
hi H1 cterm=reverse gui=reverse
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 guibg=Blue
match M1 /--.*/
call cursor(2, 2)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'x = x + 1', 'return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 4, 8, {'end_col': 19, 'hl_group': 'Todo', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 4, 0, {'end_col': 1, 'hl_group': 'H1', 'priority': 5000})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 2, {'end_col': 5, 'hl_group': 'H2'})
hi H1 cterm=underline gui=underline
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'o'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', '["'']', 20)
call cursor(2, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 15, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 16, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 13, 'hl_group': 'Todo'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=reverse gui=reverse
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', 'n', -1)
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 9, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 5, {'end_col': 17, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 2, {'end_col': 4, 'hl_group': 'Search'})
hi H1 cterm=underline gui=underline
hi H2 guibg=Blue
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = '--.*'
hi M1 ctermfg=1 guifg=Red
match M1 /\<x\>/
hi M2 guibg=Blue
2match M2 /1/
call cursor(3, 20)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 13, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 6, {'end_col': 9, 'hl_group': 'H1'})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 guifg=Red
set hls | let @/ = '--.*'
hi M1 ctermbg=4 guibg=Blue
match M1 /local/
call cursor(3, 2)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 17, 'hl_group': 'H2', 'priority': 5000})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 guifg=Red
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = '["'']'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', 'o', 0)
hi M2 ctermfg=1 guifg=Red
2match M2 /["']/
call cursor(1, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 9, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 6, 'hl_group': 'H1'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'o'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', '\<x\>', -1)
call cursor(1, 1)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'local x = "hello world" -- a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 9, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 9, 'hl_group': 'Todo', 'priority': 4096})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 9, 'hl_group': 'H1'})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search guibg=Blue
set hls | let @/ = 'end'
hi M2 cterm=reverse gui=reverse
2match M2 /--.*/
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 15, 'hl_group': 'H2', 'priority': 0})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 16, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 13, 'hl_group': 'H1'})
hi H1 cterm=underline gui=underline
hi H2 ctermfg=1 guifg=Red
set hls | let @/ = '\<x\>'
call cursor(2, 5)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 13, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 9, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 13, 'hl_group': 'H1'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=underline gui=underline
hi CurSearch guibg=Blue
set hls | let @/ = '--.*'
call cursor(1, 1)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 13, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 12, 'hl_group': 'Search'})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=reverse gui=reverse
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi M1 cterm=underline gui=underline
match M1 /--.*/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', '-- only a comment', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 8, {'end_col': 15, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 3, 'hl_group': 'Search', 'priority': 5000})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 8, {'end_col': 18, 'hl_group': 'Search'})
hi H1 cterm=underline gui=underline
hi H2 guibg=Blue
hi clear Search | hi Search cterm=underline gui=underline
hi M2 guibg=Blue
2match M2 /o/
call cursor(5, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 2, 'hl_group': 'Search', 'priority': 10})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 11, 'hl_group': 'H1'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '\<x\>'
call cursor(1, 12)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 6, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 7, 'hl_group': 'Todo', 'priority': 4096})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 6, 'hl_group': 'Todo'})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search cterm=underline gui=underline
call cursor(1, 2)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'x = x + 1', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 9, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 1, {'end_col': 8, 'hl_group': 'H2'})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=underline gui=underline
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /1/
call cursor(1, 20)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end', 'x = x + 1'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 1, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 14, 'hl_group': 'Search'})
hi H1 cterm=reverse gui=reverse
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '--.*'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', 'end', 20)
hi M2 ctermfg=1 guifg=Red
2match M2 /1/
call cursor(2, 1)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 9, 'hl_group': 'H1'})
hi H1 cterm=reverse gui=reverse
hi H2 guibg=Blue
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'l'
call cursor(2, 5)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 5, {'end_col': 11, 'hl_group': 'H1', 'priority': 4096})
hi H1 cterm=underline gui=underline
hi H2 cterm=underline gui=underline
set hls | let @/ = 'local'
call cursor(3, 12)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 9, 'hl_group': 'Todo', 'priority': 4096})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 17, 'hl_group': 'Search', 'priority': 100})
hi H1 cterm=reverse gui=reverse
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = '--.*'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '\<x\>', 10)
call cursor(4, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set nu
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', '-- only a comment', 'x = x + 1', 'if x == 10 then y = ''z'' end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 13, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 7, {'end_col': 9, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 5, {'end_col': 8, 'hl_group': 'Search'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 guibg=Blue
set hls | let @/ = 'l'
call cursor(3, 5)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1', 'if x == 10 then y = ''z'' end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 4, 2, {'end_col': 7, 'hl_group': 'H1'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue
set hls | let @/ = 'n'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', '--.*', 0)
call cursor(4, 5)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 7, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 7, 'hl_group': 'Search', 'priority': 4096})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 6, 'hl_group': 'Todo'})
hi H1 cterm=reverse gui=reverse
hi H2 ctermfg=1 guifg=Red
hi clear Search | hi Search guibg=Blue
hi M1 cterm=underline gui=underline
match M1 /a/
call cursor(1, 1)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 9, 'hl_group': 'H1', 'priority': 5000})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 7, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 9, 'hl_group': 'Todo', 'priority': 4096})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=reverse gui=reverse
hi CurSearch cterm=reverse gui=reverse
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', '["'']', -1)
call cursor(1, 12)
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 14, 'hl_group': 'H1'})
hi H1 cterm=reverse gui=reverse
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'local'
call cursor(1, 5)
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 8, 'hl_group': 'H2'})
hi H1 cterm=underline gui=underline
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search guibg=Blue
set hls | let @/ = '1'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '1', 10)
call cursor(4, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 13, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 10, 'hl_group': 'H2', 'priority': 5000})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 guibg=Blue
hi clear Search | hi Search cterm=underline gui=underline
hi CurSearch guibg=Blue
set hls | let @/ = '1'
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /end/
call cursor(2, 2)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 0, {'end_col': 1, 'hl_group': 'Todo'})
hi H1 guibg=Blue
hi H2 guibg=Blue
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = 'local'
hi M1 ctermfg=1 guifg=Red
match M1 /\<x\>/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 11, 'hl_group': 'H2', 'priority': 10})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 9, 'hl_group': 'H2'})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=underline gui=underline
set hls | let @/ = 'n'
call cursor(1, 12)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 6, 'hl_group': 'Search'})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=underline gui=underline
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /1/
call cursor(1, 5)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 2, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 8, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 cterm=underline gui=underline
call matchadd('M1', 'o', 20)
call cursor(2, 5)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 9, 'hl_group': 'H1', 'priority': 5000})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 5, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 9, 'hl_group': 'H1'})
hi H1 guibg=Blue
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '\<x\>'
hi M1 ctermfg=1 guifg=Red
match M1 /["']/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 7, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 5, 'hl_group': 'Search', 'priority': 5000})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=reverse gui=reverse
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'o'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'end', 20)
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 2, {'end_col': 6, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 4, 6, {'end_col': 14, 'hl_group': 'H2', 'priority': 0})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 2, {'end_col': 14, 'hl_group': 'Search'})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermbg=4 guibg=Blue
hi M1 cterm=reverse gui=reverse
call matchadd('M1', 'o', 10)
call cursor(4, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', '-- only a comment', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 12, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 7, {'end_col': 19, 'hl_group': 'Todo'})
hi H1 cterm=reverse gui=reverse
hi H2 ctermbg=4 guibg=Blue
hi CurSearch ctermfg=1 guifg=Red
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /o/
call cursor(5, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 13, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 13, 'hl_group': 'Search'})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '1'
call cursor(4, 12)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 14, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 19, 'hl_group': 'H1', 'priority': 10})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 17, 'hl_group': 'H1'})
hi H1 cterm=underline gui=underline
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = 'o'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', 'o', 0)
hi M2 ctermfg=1 guifg=Red
2match M2 /o/
call cursor(1, 1)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'return { name = "n", n = 3 }'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 3, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 15, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 12, 'hl_group': 'Todo'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = 'a'
hi M1 cterm=reverse gui=reverse
match M1 /local/
hi M2 guibg=Blue
2match M2 /["']/
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 16, 'hl_group': 'H2'})
hi H1 cterm=reverse gui=reverse
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search cterm=underline gui=underline
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = '--.*'
hi M1 cterm=underline gui=underline
call matchadd('M1', 'end', -1)
hi M2 cterm=reverse gui=reverse
2match M2 /--.*/
call cursor(3, 20)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 9, 'hl_group': 'H2'})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 guibg=Blue
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '\<x\>'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'a', 0)
call cursor(1, 5)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 7, 'hl_group': 'Todo', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 11, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 19, 'hl_group': 'H2', 'priority': 0})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M1 cterm=reverse gui=reverse
match M1 /["']/
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'if x == 10 then y = ''z'' end', '-- only a comment', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 5, {'end_col': 16, 'hl_group': 'H2', 'priority': 10})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 2, {'end_col': 11, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 11, 'hl_group': 'H1'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=1 guifg=Red
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = 'n'
hi M2 cterm=underline gui=underline
2match M2 /l/
call cursor(4, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 5, {'end_col': 9, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 15, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 6, 'hl_group': 'H1'})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = 'local'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'o', 20)
call cursor(2, 20)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 12, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 6, 'hl_group': 'H2', 'priority': 0})
hi H1 cterm=underline gui=underline
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = '\<x\>'
hi M2 ctermfg=1 guifg=Red
2match M2 /--.*/
call cursor(2, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', '-- only a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 3, {'end_col': 11, 'hl_group': 'H2'})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search guibg=Blue
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'o', 0)
call cursor(1, 1)
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', '-- only a comment', 'return { name = "n", n = 3 }'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 5, 'hl_group': 'H2'})
hi H1 guibg=Blue
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 12, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 12, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 2, 'hl_group': 'Search'})
hi H1 ctermbg=4 guibg=Blue
hi H2 cterm=reverse gui=reverse
set hls | let @/ = '["'']'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', 'o', 0)
hi M2 cterm=reverse gui=reverse
2match M2 /a/
call cursor(1, 1)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 15, 'hl_group': 'Todo'})
hi H1 cterm=underline gui=underline
hi H2 ctermfg=1 guifg=Red
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /o/
call cursor(1, 2)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'x = x + 1', 'if x == 10 then y = ''z'' end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 14, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 14, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 1, {'end_col': 2, 'hl_group': 'H1', 'priority': 100})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'a'
hi M1 cterm=underline gui=underline
call matchadd('M1', 'l', 20)
call cursor(2, 5)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 9, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 8, 'hl_group': 'H2', 'priority': 10})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M1 ctermfg=1 guifg=Red
match M1 /l/
call cursor(1, 2)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 3, 'hl_group': 'H2'})
hi H1 guibg=Blue
hi H2 guibg=Blue
hi M1 cterm=underline gui=underline
match M1 /end/
call cursor(1, 20)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 17, 'hl_group': 'Todo', 'priority': 4096})
hi H1 cterm=reverse gui=reverse
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = '1'
hi M1 guibg=Blue
call matchadd('M1', '1', 20)
call cursor(2, 1)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', '-- only a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 9, 'hl_group': 'H2', 'priority': 100})
hi H1 ctermbg=4 guibg=Blue
hi H2 guibg=Blue
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'a'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '\<x\>', 0)
call cursor(1, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 4, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 4, 'hl_group': 'H2'})
hi H1 guibg=Blue
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = '\<x\>'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', '["'']', 0)
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /end/
call cursor(2, 20)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 10, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 6, 'hl_group': 'Search', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 1, 'hl_group': 'H2'})
hi H1 guibg=Blue
hi H2 guibg=Blue
set hls | let @/ = 'end'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /\<x\>/
call cursor(1, 12)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 7, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 12, 'hl_group': 'Todo', 'priority': 0})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 15, 'hl_group': 'Todo'})
hi H1 guibg=Blue
hi H2 ctermfg=1 guifg=Red
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = '\<x\>'
hi M2 cterm=underline gui=underline
2match M2 /o/
call cursor(1, 5)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 6, 'hl_group': 'Todo', 'priority': 0})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 1, 'hl_group': 'H1'})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 cterm=underline gui=underline
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
hi CurSearch guibg=Blue
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 16, 'hl_group': 'H2', 'priority': 5000})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'end'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /["']/
call cursor(2, 1)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 9, 'hl_group': 'Search'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=reverse gui=reverse
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '\<x\>'
hi M2 ctermfg=1 guifg=Red
2match M2 /a/
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 2, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 17, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 11, 'hl_group': 'Search', 'priority': 4096})
hi H1 cterm=reverse gui=reverse
hi H2 ctermfg=1 guifg=Red
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = '--.*'
hi M1 cterm=underline gui=underline
call matchadd('M1', '--.*', 20)
call cursor(3, 1)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 2, {'end_col': 3, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 1, 'hl_group': 'H2', 'priority': 0})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 12, 'hl_group': 'H1'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=1 guifg=Red
set hls | let @/ = 'n'
call cursor(4, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 10, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 17, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'local'
hi M2 cterm=underline gui=underline
2match M2 /l/
call cursor(1, 2)
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 9, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 5, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 0, {'end_col': 1, 'hl_group': 'Search'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /["']/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 2, {'end_col': 4, 'hl_group': 'Search'})
hi H1 cterm=reverse gui=reverse
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search ctermbg=4 guibg=Blue
call cursor(1, 5)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 8, 'hl_group': 'Search', 'priority': 10})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 2, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 11, 'hl_group': 'H1'})
hi H1 guibg=Blue
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search guibg=Blue
set hls | let @/ = 'n'
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /n/
call cursor(1, 2)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'x = x + 1', 'for i = 1, 100 do print(i) end', '-- only a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 6, 'hl_group': 'Search', 'priority': 5000})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 guibg=Blue
call matchadd('M1', 'end', 10)
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', '-- only a comment', 'x = x + 1', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 7, 'hl_group': 'Todo'})
hi H1 cterm=reverse gui=reverse
hi H2 ctermbg=4 guibg=Blue
set hls | let @/ = '\<x\>'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '\<x\>', 0)
call cursor(4, 1)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 11, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 11, 'hl_group': 'Search', 'priority': 5000})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 4, 'hl_group': 'Todo'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=reverse gui=reverse
hi clear Search | hi Search guibg=Blue
set hls | let @/ = 'n'
hi M1 guibg=Blue
call matchadd('M1', '\<x\>', -1)
hi M2 guibg=Blue
2match M2 /--.*/
call cursor(1, 1)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 13, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 14, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 13, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermfg=1 guifg=Red
hi clear Search | hi Search guibg=Blue
set hls | let @/ = 'a'
hi M1 cterm=underline gui=underline
call matchadd('M1', '\<x\>', 20)
call cursor(3, 20)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 16, 'hl_group': 'H1'})
hi H1 cterm=underline gui=underline
hi H2 guibg=Blue
set hls | let @/ = '\<x\>'
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', '-- only a comment', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 9, 'hl_group': 'H1', 'priority': 4096})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M1 guibg=Blue
match M1 /o/
call cursor(1, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 12, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 9, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 13, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'a'
hi M1 guibg=Blue
call matchadd('M1', 'end', 10)
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /a/
call cursor(1, 12)
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 11, 'hl_group': 'H2', 'priority': 5000})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 7, 'hl_group': 'Search'})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 guifg=Red
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'l'
hi M2 ctermfg=1 guifg=Red
2match M2 /o/
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 15, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 4, 'hl_group': 'H1', 'priority': 100})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=underline gui=underline
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'o', 0)
call cursor(1, 12)
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 8, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 2, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 16, 'hl_group': 'Todo'})
hi H1 guibg=Blue
hi H2 cterm=underline gui=underline
hi M2 cterm=underline gui=underline
2match M2 /\<x\>/
call cursor(1, 12)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 8, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 14, 'hl_group': 'H1'})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'l'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'local', -1)
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 5, 'hl_group': 'Search'})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=reverse gui=reverse
hi clear Search | hi Search cterm=reverse gui=reverse
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /local/
hi M2 ctermfg=1 guifg=Red
2match M2 /local/
call cursor(3, 12)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 12, 'hl_group': 'Todo', 'priority': 4096})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 7, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 9, 'hl_group': 'H2', 'priority': 100})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 guibg=Blue
call cursor(2, 12)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', '-- only a comment', 'local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 4, 'hl_group': 'Todo', 'priority': 4096})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermfg=1 guifg=Red
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '["'']', 20)
call cursor(4, 20)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 11, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 1, 'hl_group': 'Search', 'priority': 5000})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=underline gui=underline
hi clear Search | hi Search guibg=Blue
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = 'local'
hi M1 guibg=Blue
call matchadd('M1', 'end', 20)
call cursor(1, 2)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'x = x + 1', 'local x = "hello world" -- a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 3, {'end_col': 14, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 0, {'end_col': 7, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 6, {'end_col': 14, 'hl_group': 'Search', 'priority': 10})
hi H1 ctermbg=4 guibg=Blue
hi H2 cterm=underline gui=underline
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = 'n'
hi M1 guibg=Blue
call matchadd('M1', 'a', 20)
call cursor(4, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 13, 'hl_group': 'H1', 'priority': 5000})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 17, 'hl_group': 'Search'})
hi H1 guibg=Blue
hi H2 cterm=reverse gui=reverse
set hls | let @/ = '1'
hi M1 cterm=underline gui=underline
match M1 /1/
call cursor(1, 5)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 8, 'hl_group': 'Search', 'priority': 5000})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'end'
hi M1 guibg=Blue
match M1 /1/
hi M2 ctermbg=4 guibg=Blue
2match M2 /1/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 5, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 10, 'hl_group': 'H1', 'priority': 10})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 16, 'hl_group': 'H2'})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=underline gui=underline
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'a'
hi M2 cterm=reverse gui=reverse
2match M2 /a/
call cursor(1, 20)
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 3, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 10, 'hl_group': 'Todo'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 guibg=Blue
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = 'n'
call cursor(1, 1)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'x = x + 1'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 7, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 7, {'end_col': 9, 'hl_group': 'Todo', 'priority': 0})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=reverse gui=reverse
hi clear Search | hi Search guibg=Blue
set hls | let @/ = 'end'
hi M1 guibg=Blue
match M1 /--.*/
call cursor(3, 2)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', '-- only a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 17, 'hl_group': 'H1'})
hi H1 guibg=Blue
hi H2 ctermfg=1 guifg=Red
set hls | let @/ = 'n'
call cursor(2, 12)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'x = x + 1', '-- only a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 12, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 18, 'hl_group': 'Search', 'priority': 5000})
hi H1 cterm=underline gui=underline
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M1 guibg=Blue
match M1 /n/
hi M2 cterm=underline gui=underline
2match M2 /o/
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 3, {'end_col': 12, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 0, {'end_col': 12, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 10, 'hl_group': 'H1'})
hi H1 guibg=Blue
hi H2 ctermfg=1 guifg=Red
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '--.*'
hi M1 ctermbg=4 guibg=Blue
match M1 /l/
call cursor(2, 20)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'return { name = "n", n = 3 }'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 4, 'hl_group': 'Search', 'priority': 0})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '["'']'
hi M2 ctermbg=4 guibg=Blue
2match M2 /["']/
call cursor(2, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 0, {'end_col': 5, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 12, 'hl_group': 'H2', 'priority': 0})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 12, 'hl_group': 'H1'})
hi H1 cterm=reverse gui=reverse
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = 'l'
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /--.*/
call cursor(3, 1)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'x = x + 1', '-- only a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 9, 'hl_group': 'Todo'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 guibg=Blue
hi clear Search | hi Search cterm=reverse gui=reverse
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = '["'']'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', 'local', 20)
call cursor(2, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', '-- only a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 8, 'hl_group': 'Search', 'priority': 100})
hi H1 cterm=underline gui=underline
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermfg=1 guifg=Red
call cursor(3, 1)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'x = x + 1'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 5, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 9, 'hl_group': 'H1'})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'end'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'end', -1)
hi M2 guibg=Blue
2match M2 /["']/
call cursor(2, 2)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 7, 'hl_group': 'H1', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 9, 'hl_group': 'Todo', 'priority': 5000})
hi H1 cterm=underline gui=underline
hi H2 cterm=reverse gui=reverse
hi clear Search | hi Search cterm=underline gui=underline
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '["'']'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', 'local', -1)
call cursor(1, 20)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set nu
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
call setline(1, ['for i = 1, 100 do print(i) end', '-- only a comment', 'x = x + 1', 'local x = "hello world" -- a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 3, {'end_col': 8, 'hl_group': 'Search'})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = 'local'
call cursor(1, 20)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', '-- only a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 6, {'end_col': 13, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 7, 'hl_group': 'Todo'})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search ctermfg=1 guifg=Red
hi M1 guibg=Blue
call matchadd('M1', 'n', 10)
hi M2 ctermfg=1 guifg=Red
2match M2 /a/
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'x = x + 1', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 11, 'hl_group': 'H1', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 6, 'hl_group': 'H1'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=underline gui=underline
hi clear Search | hi Search guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '1'
hi M1 cterm=underline gui=underline
match M1 /["']/
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /l/
call cursor(4, 5)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set nu
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 4, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 guibg=Blue
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = 'n'
call cursor(4, 2)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 12, 'hl_group': 'Todo', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 15, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 13, 'hl_group': 'Todo', 'priority': 4096})
hi H1 cterm=reverse gui=reverse
hi H2 guibg=Blue
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = '--.*'
hi M1 cterm=reverse gui=reverse
match M1 /n/
hi M2 cterm=reverse gui=reverse
2match M2 /["']/
call cursor(1, 12)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 5, {'end_col': 12, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 3, 'hl_group': 'Search'})
hi H1 guibg=Blue
hi H2 ctermbg=4 guibg=Blue
set hls | let @/ = '["'']'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', '["'']', 20)
call cursor(5, 1)
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 1, {'end_col': 2, 'hl_group': 'Search', 'priority': 10})
silent! call nvim_buf_set_extmark(0, g:ns, 4, 3, {'end_col': 15, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 11, 'hl_group': 'H1'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=underline gui=underline
hi clear Search | hi Search guibg=Blue
hi M1 cterm=underline gui=underline
match M1 /end/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 0, {'end_col': 7, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 14, 'hl_group': 'Todo'})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search cterm=reverse gui=reverse
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '1', -1)
call cursor(1, 1)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 11, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = 'l'
hi M1 cterm=underline gui=underline
call matchadd('M1', 'local', -1)
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', '-- only a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 7, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 3, 'hl_group': 'H1'})
hi H1 cterm=underline gui=underline
hi H2 cterm=underline gui=underline
hi CurSearch cterm=underline gui=underline
set hls | let @/ = 'o'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /n/
call cursor(2, 5)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end', '-- only a comment', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 12, 'hl_group': 'H2', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 17, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 9, 'hl_group': 'Search'})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=underline gui=underline
hi clear Search | hi Search cterm=reverse gui=reverse
hi CurSearch guibg=Blue
set hls | let @/ = '--.*'
hi M2 ctermbg=4 guibg=Blue
2match M2 /a/
call cursor(2, 5)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', '-- only a comment', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 7, {'end_col': 13, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 1, {'end_col': 12, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 4, {'end_col': 15, 'hl_group': 'Search'})
hi H1 cterm=reverse gui=reverse
hi H2 ctermfg=1 guifg=Red
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = 'a'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '\<x\>', -1)
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', '-- only a comment', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 11, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermfg=1 guifg=Red
set hls | let @/ = '\<x\>'
hi M2 guibg=Blue
2match M2 /end/
call cursor(2, 5)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'return { name = "n", n = 3 }'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 9, 'hl_group': 'Search'})
hi H1 cterm=reverse gui=reverse
hi H2 guibg=Blue
hi CurSearch ctermfg=1 guifg=Red
call cursor(1, 12)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 17, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 5, 'hl_group': 'Search', 'priority': 5000})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 4, 'hl_group': 'H2', 'priority': 4096})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search cterm=underline gui=underline
hi CurSearch guibg=Blue
set hls | let @/ = 'n'
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 5, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 10, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 7, 'hl_group': 'Todo', 'priority': 5000})
hi H1 ctermbg=4 guibg=Blue
hi H2 cterm=underline gui=underline
set hls | let @/ = 'a'
hi M1 cterm=reverse gui=reverse
match M1 /a/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 5, 'hl_group': 'H1', 'priority': 4096})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 11, 'hl_group': 'H1'})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = '--.*'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'local', -1)
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'x = x + 1'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 9, 'hl_group': 'Todo'})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'a'
hi M2 cterm=reverse gui=reverse
2match M2 /\<x\>/
call cursor(2, 20)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 0, {'end_col': 5, 'hl_group': 'Search', 'priority': 10})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 1, {'end_col': 12, 'hl_group': 'Search', 'priority': 0})
hi H1 guibg=Blue
hi H2 guibg=Blue
hi clear Search | hi Search guibg=Blue
set hls | let @/ = '["'']'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', 'local', 20)
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', '-- only a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 8, 'hl_group': 'Todo'})
hi H1 cterm=underline gui=underline
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = '\<x\>'
call cursor(2, 5)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 5, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 12, 'hl_group': 'Todo'})
hi H1 guibg=Blue
hi H2 ctermfg=1 guifg=Red
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', '\<x\>', 10)
hi M2 ctermbg=4 guibg=Blue
2match M2 /--.*/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 17, 'hl_group': 'Search', 'priority': 0})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 3, {'end_col': 15, 'hl_group': 'H2'})
hi H1 guibg=Blue
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = '1'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'a', 10)
call cursor(1, 1)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 5, {'end_col': 11, 'hl_group': 'Todo', 'priority': 100})
hi H1 guibg=Blue
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = 'end'
call cursor(1, 5)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 9, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 6, 'hl_group': 'H1'})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 cterm=reverse gui=reverse
match M1 /n/
hi M2 ctermfg=1 guifg=Red
2match M2 /--.*/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', '-- only a comment', 'print(''a'', 42, y)'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 6, {'end_col': 9, 'hl_group': 'Search'})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '["'']'
call cursor(1, 12)
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 17, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 11, 'hl_group': 'H1'})
hi H1 ctermfg=1 guifg=Red
hi H2 guibg=Blue
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'l'
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /["']/
call cursor(1, 1)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment'])
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 6, 'hl_group': 'H1', 'priority': 4096})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 3, {'end_col': 6, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 3, 'hl_group': 'Search'})
hi H1 cterm=underline gui=underline
hi H2 guibg=Blue
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = '\<x\>'
call cursor(2, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.call cterm=italic gui=italic
hi @tshl.name ctermbg=4 guibg=Blue
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '["'']'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', '1', 0)
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', '-- only a comment'])
hi @tshl.name ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.cap cterm=reverse gui=reverse
hi @tshl.low cterm=reverse gui=reverse
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = '\<x\>'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '1', 10)
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.call cterm=reverse gui=reverse
hi @tshl.cap cterm=underline gui=underline
hi @tshl.bin cterm=underline gui=underline
hi @tshl.left ctermbg=4 guibg=Blue
hi clear Search | hi Search guibg=Blue
set hls | let @/ = '\<x\>'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', 'n', 10)
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)'])
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.cap ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.left ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '1'
hi M1 cterm=reverse gui=reverse
match M1 /l/
hi M2 ctermbg=4 guibg=Blue
2match M2 /n/
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment', 'x = x + 1', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }'])
hi @tshl.bin cterm=italic gui=italic
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.call ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch cterm=underline gui=underline
set hls | let @/ = 'n'
call cursor(5, 1)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', '-- only a comment', 'for i = 1, 100 do print(i) end', 'x = x + 1'])
hi @tshl.high ctermfg=1 guifg=Red
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low cterm=italic gui=italic
set hls | let @/ = 'a'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', 'l', 10)
hi M2 ctermfg=1 guifg=Red
2match M2 /l/
call cursor(4, 1)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.call ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.cap guibg=Blue
hi @tshl.bin cterm=reverse gui=reverse
hi @tshl.name cterm=underline gui=underline
call cursor(3, 12)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end'])
hi @tshl.high guibg=Blue
hi @tshl.call cterm=bold gui=bold
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin cterm=bold gui=bold
hi CurSearch ctermbg=4 guibg=Blue
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'o', 0)
call cursor(3, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', '-- only a comment', 'local x = "hello world" -- a comment'])
hi @tshl.left cterm=bold gui=bold
hi @tshl.low ctermbg=4 guibg=Blue
hi @tshl.high guibg=Blue
hi @tshl.cap cterm=bold gui=bold
hi @tshl.name ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'l'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'o', 20)
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', 'x = x + 1'])
hi @tshl.call ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.high ctermfg=1 guifg=Red
hi @tshl.bin cterm=italic gui=italic
hi CurSearch ctermbg=4 guibg=Blue
hi M1 guibg=Blue
call matchadd('M1', 'l', 0)
call cursor(3, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'x = x + 1', 'print(''a'', 42, y)'])
hi @tshl.high cterm=bold gui=bold
hi @tshl.name cterm=reverse gui=reverse
hi @tshl.call ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M2 cterm=reverse gui=reverse
2match M2 /end/
call cursor(3, 2)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment'])
hi @tshl.bin ctermbg=4 guibg=Blue
hi @tshl.high cterm=bold gui=bold
hi @tshl.low cterm=bold gui=bold
set hls | let @/ = '1'
hi M1 guibg=Blue
call matchadd('M1', '["'']', 10)
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'for i = 1, 100 do print(i) end'])
hi @tshl.name ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin guibg=Blue
hi @tshl.low ctermfg=1 guifg=Red
set hls | let @/ = '\<x\>'
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'x = x + 1', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)'])
hi @tshl.cap cterm=underline gui=underline
hi @tshl.high cterm=underline gui=underline
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin cterm=bold gui=bold
hi @tshl.call cterm=reverse gui=reverse
hi clear Search | hi Search cterm=reverse gui=reverse
call cursor(5, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'for i = 1, 100 do print(i) end'])
hi @tshl.high ctermfg=1 guifg=Red
hi @tshl.name ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.call cterm=bold gui=bold
hi @tshl.bin cterm=reverse gui=reverse
hi @tshl.left cterm=italic gui=italic
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'o'
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.low ctermfg=1 guifg=Red
hi @tshl.name ctermbg=4 guibg=Blue
hi @tshl.call ctermfg=1 guifg=Red
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = '\<x\>'
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.name cterm=underline gui=underline
hi @tshl.call cterm=reverse gui=reverse
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.low guibg=Blue
hi @tshl.bin cterm=reverse gui=reverse
hi clear Search | hi Search ctermfg=1 guifg=Red
hi M1 ctermbg=4 guibg=Blue
match M1 /1/
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /["']/
call cursor(2, 12)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end'])
hi @tshl.cap ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin ctermbg=4 guibg=Blue
hi @tshl.high cterm=bold gui=bold
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = 'n'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', 'end', 10)
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end'])
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.call ctermfg=1 guifg=Red
hi @tshl.high cterm=underline gui=underline
hi @tshl.low cterm=underline gui=underline
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end'])
hi @tshl.name cterm=underline gui=underline
hi @tshl.call ctermbg=4 guibg=Blue
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin cterm=bold gui=bold
hi @tshl.high cterm=reverse gui=reverse
set hls | let @/ = '\<x\>'
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'x = x + 1', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.high cterm=underline gui=underline
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.call ctermfg=1 guifg=Red
hi @tshl.bin guibg=Blue
hi @tshl.name ctermfg=1 guifg=Red
set hls | let @/ = 'local'
hi M2 cterm=reverse gui=reverse
2match M2 /["']/
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end', 'x = x + 1'])
hi @tshl.high guibg=Blue
hi @tshl.bin guibg=Blue
hi @tshl.cap ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.call guibg=Blue
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = '["'']'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', 'n', 10)
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.cap cterm=underline gui=underline
hi @tshl.left ctermbg=4 guibg=Blue
hi @tshl.call ctermbg=4 guibg=Blue
hi @tshl.high cterm=underline gui=underline
hi @tshl.bin cterm=reverse gui=reverse
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M1 ctermbg=4 guibg=Blue
match M1 /o/
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
hi @tshl.bin cterm=bold gui=bold
hi @tshl.low cterm=underline gui=underline
hi @tshl.cap guibg=Blue
hi @tshl.left cterm=italic gui=italic
hi @tshl.call cterm=italic gui=italic
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = 'o'
call cursor(1, 20)
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', '-- only a comment', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment'])
hi @tshl.call cterm=underline gui=underline
hi @tshl.high cterm=underline gui=underline
hi @tshl.left guibg=Blue
hi @tshl.name ctermfg=1 guifg=Red
hi clear Search | hi Search ctermfg=1 guifg=Red
hi CurSearch cterm=reverse gui=reverse
hi M1 cterm=reverse gui=reverse
match M1 /a/
call cursor(5, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'x = x + 1'])
hi @tshl.low ctermfg=1 guifg=Red
hi @tshl.cap cterm=italic gui=italic
hi CurSearch cterm=underline gui=underline
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', '\<x\>', -1)
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1', '-- only a comment', 'if x == 10 then y = ''z'' end'])
hi @tshl.high cterm=italic gui=italic
hi @tshl.left cterm=italic gui=italic
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call cursor(2, 20)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'if x == 10 then y = ''z'' end'])
hi @tshl.call cterm=reverse gui=reverse
hi @tshl.cap cterm=underline gui=underline
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.name cterm=reverse gui=reverse
hi clear Search | hi Search guibg=Blue
set hls | let @/ = 'end'
call cursor(2, 2)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.high cterm=underline gui=underline
hi @tshl.bin ctermbg=4 guibg=Blue
hi @tshl.call cterm=underline gui=underline
hi @tshl.left guibg=Blue
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = 'end'
hi M1 guibg=Blue
match M1 /["']/
hi M2 ctermbg=4 guibg=Blue
2match M2 /a/
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.cap ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=italic gui=italic
hi M1 ctermfg=1 guifg=Red
match M1 /n/
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /o/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', '-- only a comment', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end'])
hi @tshl.low ctermfg=1 guifg=Red
hi @tshl.left cterm=bold gui=bold
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.call ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin cterm=underline gui=underline
hi CurSearch cterm=reverse gui=reverse
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '["'']', -1)
call cursor(4, 20)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'print(''a'', 42, y)', '-- only a comment'])
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = '--.*'
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /a/
call cursor(2, 1)
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', '-- only a comment', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.bin cterm=underline gui=underline
hi @tshl.call ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'n'
hi M1 guibg=Blue
match M1 /\<x\>/
call cursor(4, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end'])
hi @tshl.call cterm=reverse gui=reverse
hi @tshl.cap cterm=reverse gui=reverse
hi @tshl.left cterm=bold gui=bold
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /o/
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'x = x + 1', 'local x = "hello world" -- a comment'])
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin guibg=Blue
hi @tshl.low ctermfg=1 guifg=Red
set hls | let @/ = '--.*'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '1', 0)
hi M2 ctermfg=1 guifg=Red
2match M2 /["']/
call cursor(1, 12)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment'])
hi @tshl.cap ctermbg=4 guibg=Blue
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'l'
hi M1 ctermfg=1 guifg=Red
match M1 /end/
call cursor(1, 1)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'if x == 10 then y = ''z'' end'])
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.call cterm=italic gui=italic
hi @tshl.cap cterm=underline gui=underline
hi @tshl.left ctermbg=4 guibg=Blue
hi M2 guibg=Blue
2match M2 /["']/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }'])
hi @tshl.cap cterm=reverse gui=reverse
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.low cterm=bold gui=bold
hi @tshl.call cterm=underline gui=underline
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = 'local'
call cursor(4, 1)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
hi @tshl.call cterm=reverse gui=reverse
hi @tshl.name guibg=Blue
hi @tshl.high cterm=italic gui=italic
hi @tshl.left cterm=reverse gui=reverse
hi @tshl.bin ctermfg=1 guifg=Red
set hls | let @/ = '1'
hi M1 guibg=Blue
match M1 /o/
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.left ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.name cterm=underline gui=underline
hi @tshl.high cterm=italic gui=italic
hi clear Search | hi Search cterm=reverse gui=reverse
hi M1 cterm=reverse gui=reverse
match M1 /["']/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.low cterm=italic gui=italic
hi @tshl.bin ctermbg=4 guibg=Blue
hi CurSearch cterm=underline gui=underline
set hls | let @/ = 'local'
hi M1 cterm=underline gui=underline
match M1 /o/
call cursor(1, 5)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.bin cterm=bold gui=bold
hi @tshl.high ctermbg=4 guibg=Blue
hi @tshl.call ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.name guibg=Blue
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'o'
hi M2 guibg=Blue
2match M2 /--.*/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'x = x + 1'])
hi @tshl.call cterm=underline gui=underline
hi @tshl.cap cterm=reverse gui=reverse
hi @tshl.left cterm=underline gui=underline
hi @tshl.high cterm=underline gui=underline
hi @tshl.bin cterm=reverse gui=reverse
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '--.*'
hi M2 cterm=reverse gui=reverse
2match M2 /\<x\>/
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment', 'local x = "hello world" -- a comment'])
hi @tshl.low ctermfg=1 guifg=Red
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search cterm=reverse gui=reverse
hi M1 guibg=Blue
call matchadd('M1', '\<x\>', 10)
call cursor(5, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment', 'if x == 10 then y = ''z'' end'])
hi @tshl.bin guibg=Blue
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch cterm=underline gui=underline
call cursor(2, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end'])
hi @tshl.left ctermbg=4 guibg=Blue
hi @tshl.name ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = 'local'
hi M1 guibg=Blue
call matchadd('M1', 'o', 10)
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', '-- only a comment'])
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.left cterm=italic gui=italic
hi @tshl.low cterm=underline gui=underline
hi @tshl.name guibg=Blue
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = '\<x\>'
hi M2 ctermfg=1 guifg=Red
2match M2 /["']/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'x = x + 1', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end'])
hi @tshl.call cterm=underline gui=underline
hi @tshl.left cterm=underline gui=underline
hi @tshl.bin cterm=bold gui=bold
hi clear Search | hi Search cterm=reverse gui=reverse
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = 'n'
hi M1 ctermbg=4 guibg=Blue
match M1 /l/
call cursor(5, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', 'x = x + 1', 'print(''a'', 42, y)'])
hi @tshl.name ctermfg=1 guifg=Red
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.call ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.left cterm=reverse gui=reverse
hi M1 guibg=Blue
call matchadd('M1', '1', 10)
hi M2 cterm=underline gui=underline
2match M2 /1/
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', '-- only a comment', 'if x == 10 then y = ''z'' end'])
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left guibg=Blue
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = '["'']'
hi M1 cterm=underline gui=underline
call matchadd('M1', '\<x\>', 10)
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /local/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1'])
hi @tshl.name cterm=reverse gui=reverse
hi @tshl.left cterm=bold gui=bold
hi @tshl.cap guibg=Blue
hi @tshl.call ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=italic gui=italic
set hls | let @/ = '["'']'
hi M1 guibg=Blue
call matchadd('M1', 'l', 10)
call cursor(3, 12)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', 'x = x + 1'])
hi @tshl.left cterm=italic gui=italic
hi @tshl.cap cterm=underline gui=underline
hi @tshl.low cterm=underline gui=underline
hi @tshl.bin cterm=underline gui=underline
hi @tshl.name ctermfg=1 guifg=Red
hi clear Search | hi Search guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = 'a'
hi M1 ctermbg=4 guibg=Blue
match M1 /["']/
hi M2 ctermbg=4 guibg=Blue
2match M2 /n/
call cursor(2, 20)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'x = x + 1', 'print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.call guibg=Blue
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low ctermfg=1 guifg=Red
hi @tshl.cap ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch cterm=underline gui=underline
set hls | let @/ = 'end'
call cursor(3, 2)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'x = x + 1', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }'])
hi @tshl.cap cterm=reverse gui=reverse
hi @tshl.bin cterm=reverse gui=reverse
hi @tshl.low cterm=reverse gui=reverse
set hls | let @/ = 'a'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', 'a', 20)
call cursor(4, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', '-- only a comment'])
hi @tshl.high guibg=Blue
hi @tshl.call cterm=reverse gui=reverse
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '\<x\>', 20)
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'x = x + 1', 'return { name = "n", n = 3 }'])
hi @tshl.bin cterm=bold gui=bold
hi @tshl.call cterm=underline gui=underline
set hls | let @/ = 'n'
hi M1 cterm=underline gui=underline
call matchadd('M1', '1', 10)
call cursor(5, 2)
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', '-- only a comment', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'x = x + 1'])
hi @tshl.cap cterm=bold gui=bold
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin ctermfg=1 guifg=Red
set hls | let @/ = 'n'
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.name ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high cterm=italic gui=italic
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = '["'']'
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.low ctermbg=4 guibg=Blue
hi @tshl.call cterm=italic gui=italic
hi @tshl.bin cterm=reverse gui=reverse
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'l'
hi M1 cterm=underline gui=underline
call matchadd('M1', '\<x\>', 20)
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment'])
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.cap ctermbg=4 guibg=Blue
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.left cterm=reverse gui=reverse
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'local'
hi M2 ctermbg=4 guibg=Blue
2match M2 /1/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', '-- only a comment'])
hi @tshl.bin ctermbg=4 guibg=Blue
hi @tshl.low cterm=bold gui=bold
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.high guibg=Blue
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch guibg=Blue
set hls | let @/ = '\<x\>'
hi M1 ctermfg=1 guifg=Red
match M1 /n/
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /--.*/
call cursor(3, 2)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end'])
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.bin cterm=bold gui=bold
hi @tshl.high ctermbg=4 guibg=Blue
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call cursor(2, 12)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment'])
hi @tshl.low cterm=bold gui=bold
hi @tshl.call guibg=Blue
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', '-- only a comment', 'return { name = "n", n = 3 }'])
hi @tshl.low cterm=italic gui=italic
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.left cterm=reverse gui=reverse
set hls | let @/ = '\<x\>'
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set nu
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
call setline(1, ['if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end'])
hi @tshl.name guibg=Blue
hi @tshl.low cterm=underline gui=underline
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.cap cterm=italic gui=italic
set hls | let @/ = '\<x\>'
call cursor(1, 1)
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
hi @tshl.name ctermbg=4 guibg=Blue
hi @tshl.call cterm=italic gui=italic
hi @tshl.left cterm=reverse gui=reverse
set hls | let @/ = 'a'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'end', 0)
call cursor(2, 1)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }'])
hi @tshl.high cterm=italic gui=italic
hi @tshl.name cterm=italic gui=italic
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'local', 10)
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /a/
call cursor(5, 5)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment', '-- only a comment'])
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.call cterm=reverse gui=reverse
set hls | let @/ = 'l'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', 'l', 0)
hi M2 ctermbg=4 guibg=Blue
2match M2 /--.*/
call cursor(4, 20)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)'])
hi @tshl.name cterm=bold gui=bold
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.cap guibg=Blue
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = 'end'
call cursor(3, 12)
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1', '-- only a comment', 'print(''a'', 42, y)'])
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.call ctermfg=1 guifg=Red
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.left ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.high cterm=italic gui=italic
set hls | let @/ = '["'']'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /\<x\>/
call cursor(5, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end'])
hi @tshl.low cterm=bold gui=bold
hi @tshl.left ctermbg=4 guibg=Blue
hi @tshl.name cterm=underline gui=underline
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment'])
hi @tshl.left cterm=underline gui=underline
hi @tshl.low cterm=bold gui=bold
set hls | let @/ = 'o'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '\<x\>', -1)
call cursor(1, 5)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', '-- only a comment'])
hi @tshl.bin cterm=underline gui=underline
hi @tshl.call ctermbg=4 guibg=Blue
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = '--.*'
hi M1 cterm=reverse gui=reverse
match M1 /local/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.left ctermfg=1 guifg=Red
hi CurSearch ctermfg=1 guifg=Red
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '\<x\>', 10)
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', '-- only a comment'])
hi @tshl.call ctermfg=1 guifg=Red
hi @tshl.high cterm=italic gui=italic
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = '["'']'
call cursor(2, 2)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', '-- only a comment', 'x = x + 1', 'for i = 1, 100 do print(i) end'])
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.high ctermbg=4 guibg=Blue
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.left guibg=Blue
hi @tshl.bin cterm=underline gui=underline
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'n'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /--.*/
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)'])
hi @tshl.left guibg=Blue
hi @tshl.high ctermfg=1 guifg=Red
hi @tshl.low cterm=italic gui=italic
set hls | let @/ = '--.*'
hi M1 cterm=reverse gui=reverse
match M1 /1/
call cursor(1, 5)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.name guibg=Blue
hi @tshl.cap cterm=underline gui=underline
hi clear Search | hi Search ctermfg=1 guifg=Red
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = 'o'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', 'l', 20)
call cursor(2, 5)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }'])
hi @tshl.low cterm=bold gui=bold
hi @tshl.name cterm=underline gui=underline
hi @tshl.high cterm=bold gui=bold
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'n'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '\<x\>', -1)
call cursor(3, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'local x = "hello world" -- a comment'])
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.name cterm=italic gui=italic
hi @tshl.low cterm=italic gui=italic
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.left ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '1'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '1', -1)
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', '-- only a comment', 'x = x + 1'])
hi @tshl.left cterm=underline gui=underline
hi @tshl.bin cterm=bold gui=bold
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.call guibg=Blue
hi @tshl.high cterm=italic gui=italic
hi clear Search | hi Search cterm=reverse gui=reverse
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = '1'
hi M2 guibg=Blue
2match M2 /local/
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.call ctermfg=1 guifg=Red
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = 'l'
hi M1 cterm=underline gui=underline
match M1 /["']/
call cursor(1, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.left ctermbg=4 guibg=Blue
hi @tshl.call cterm=bold gui=bold
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = 'l'
call cursor(1, 2)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('ve', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.high cterm=underline gui=underline
hi @tshl.bin cterm=italic gui=italic
hi @tshl.call ctermfg=1 guifg=Red
hi @tshl.cap cterm=bold gui=bold
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '1'
call cursor(2, 2)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'if x == 10 then y = ''z'' end', '-- only a comment', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)'])
hi @tshl.call cterm=italic gui=italic
hi @tshl.low cterm=italic gui=italic
hi @tshl.left ctermfg=1 guifg=Red
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.name cterm=italic gui=italic
call cursor(4, 12)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end'])
hi @tshl.low ctermfg=1 guifg=Red
hi @tshl.left ctermbg=4 guibg=Blue
hi CurSearch cterm=underline gui=underline
set hls | let @/ = 'l'
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment'])
hi @tshl.high cterm=italic gui=italic
hi @tshl.low cterm=italic gui=italic
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.name ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch guibg=Blue
set hls | let @/ = '["'']'
call cursor(1, 20)
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment'])
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.cap ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin cterm=bold gui=bold
hi @tshl.left ctermfg=1 guifg=Red
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch guibg=Blue
set hls | let @/ = '1'
hi M2 guibg=Blue
2match M2 /--.*/
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', '-- only a comment', 'x = x + 1', 'return { name = "n", n = 3 }'])
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.low guibg=Blue
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.call cterm=reverse gui=reverse
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '\<x\>', 20)
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'if x == 10 then y = ''z'' end', '-- only a comment', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end'])
hi @tshl.call cterm=bold gui=bold
hi @tshl.high cterm=reverse gui=reverse
set hls | let @/ = '["'']'
hi M1 ctermbg=4 guibg=Blue
match M1 /a/
hi M2 cterm=reverse gui=reverse
2match M2 /l/
call cursor(5, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.name ctermbg=4 guibg=Blue
hi @tshl.bin cterm=reverse gui=reverse
hi @tshl.call ctermbg=4 guibg=Blue
hi clear Search | hi Search cterm=underline gui=underline
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 cterm=reverse gui=reverse
match M1 /["']/
hi M2 cterm=underline gui=underline
2match M2 /end/
call cursor(1, 2)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'print(''a'', 42, y)'])
hi @tshl.call cterm=bold gui=bold
hi @tshl.name ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'o'
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }'])
hi @tshl.call cterm=bold gui=bold
hi @tshl.left cterm=reverse gui=reverse
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch cterm=underline gui=underline
set hls | let @/ = '["'']'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '\<x\>', 0)
hi M2 guibg=Blue
2match M2 /1/
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.low ctermbg=4 guibg=Blue
hi @tshl.call ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left cterm=reverse gui=reverse
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /["']/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)', '-- only a comment'])
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '["'']'
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end'])
hi @tshl.left cterm=italic gui=italic
hi @tshl.name cterm=underline gui=underline
hi @tshl.low ctermbg=4 guibg=Blue
hi @tshl.cap cterm=italic gui=italic
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'l', 10)
hi M2 ctermbg=4 guibg=Blue
2match M2 /l/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'print(''a'', 42, y)'])
hi @tshl.call cterm=underline gui=underline
hi @tshl.low cterm=underline gui=underline
hi @tshl.bin cterm=reverse gui=reverse
hi @tshl.high guibg=Blue
hi @tshl.name guibg=Blue
hi clear Search | hi Search ctermfg=1 guifg=Red
hi M1 guibg=Blue
match M1 /a/
hi M2 guibg=Blue
2match M2 /n/
call cursor(1, 2)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1'])
hi @tshl.low ctermbg=4 guibg=Blue
hi @tshl.cap cterm=underline gui=underline
hi @tshl.name cterm=reverse gui=reverse
hi @tshl.left cterm=italic gui=italic
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 cterm=underline gui=underline
match M1 /--.*/
hi M2 ctermbg=4 guibg=Blue
2match M2 /1/
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.call ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = '--.*'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /--.*/
call cursor(1, 12)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', '-- only a comment', 'for i = 1, 100 do print(i) end'])
hi @tshl.bin cterm=italic gui=italic
hi @tshl.low cterm=bold gui=bold
hi clear Search | hi Search cterm=reverse gui=reverse
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = '1'
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)'])
hi @tshl.cap cterm=reverse gui=reverse
hi @tshl.high ctermbg=4 guibg=Blue
hi @tshl.low cterm=underline gui=underline
hi @tshl.call cterm=underline gui=underline
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = '--.*'
hi M1 guibg=Blue
match M1 /1/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }'])
hi @tshl.left cterm=underline gui=underline
hi @tshl.call cterm=italic gui=italic
hi @tshl.bin cterm=italic gui=italic
hi @tshl.name ctermfg=1 guifg=Red
call cursor(4, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'if x == 10 then y = ''z'' end'])
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left ctermfg=1 guifg=Red
hi @tshl.name cterm=reverse gui=reverse
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = 'end'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'n', 0)
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
hi @tshl.cap ctermbg=4 guibg=Blue
hi @tshl.name cterm=underline gui=underline
hi @tshl.call cterm=italic gui=italic
set hls | let @/ = 'a'
hi M1 ctermfg=1 guifg=Red
match M1 /["']/
call cursor(1, 20)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end'])
hi @tshl.low cterm=italic gui=italic
hi @tshl.name ctermbg=4 guibg=Blue
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.cap cterm=underline gui=underline
hi @tshl.call cterm=bold gui=bold
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = 'a'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '1', 10)
call cursor(2, 5)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)'])
hi @tshl.left ctermfg=1 guifg=Red
hi @tshl.high cterm=underline gui=underline
hi @tshl.name guibg=Blue
set hls | let @/ = '\<x\>'
hi M1 ctermbg=4 guibg=Blue
match M1 /["']/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end'])
hi @tshl.left ctermbg=4 guibg=Blue
hi @tshl.bin cterm=bold gui=bold
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.name ctermfg=1 guifg=Red
hi @tshl.low cterm=italic gui=italic
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = '1'
hi M1 guibg=Blue
call matchadd('M1', 'a', 10)
call cursor(1, 12)
hi clear Visual | hi Visual cterm=reverse gui=reverse
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment'])
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.call cterm=reverse gui=reverse
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = '1'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', '--.*', 0)
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.call ctermbg=4 guibg=Blue
hi @tshl.name ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'end'
hi M1 cterm=underline gui=underline
call matchadd('M1', '--.*', -1)
hi M2 guibg=Blue
2match M2 /--.*/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.call cterm=italic gui=italic
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', 'n', 10)
call cursor(3, 12)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment'])
hi @tshl.bin cterm=underline gui=underline
hi @tshl.low cterm=italic gui=italic
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'x = x + 1', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment'])
hi @tshl.name guibg=Blue
hi @tshl.bin cterm=reverse gui=reverse
hi clear Search | hi Search cterm=underline gui=underline
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = 'end'
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', '-- only a comment', 'x = x + 1'])
hi @tshl.cap cterm=italic gui=italic
hi @tshl.low ctermbg=4 guibg=Blue
hi @tshl.call cterm=reverse gui=reverse
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = 'end'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '\<x\>', 10)
call cursor(5, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.low cterm=underline gui=underline
hi @tshl.left cterm=italic gui=italic
hi @tshl.name ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.cap cterm=bold gui=bold
hi @tshl.bin cterm=underline gui=underline
hi CurSearch cterm=underline gui=underline
set hls | let @/ = 'end'
call cursor(1, 20)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('v', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }'])
hi @tshl.low cterm=italic gui=italic
hi @tshl.high cterm=italic gui=italic
set hls | let @/ = 'l'
hi M2 ctermbg=4 guibg=Blue
2match M2 /n/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', '-- only a comment', 'x = x + 1', 'print(''a'', 42, y)'])
hi @tshl.low cterm=italic gui=italic
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.left cterm=italic gui=italic
hi @tshl.high cterm=reverse gui=reverse
hi CurSearch cterm=underline gui=underline
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }'])
hi @tshl.name ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high cterm=italic gui=italic
hi @tshl.cap cterm=italic gui=italic
hi @tshl.call ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'o'
hi M1 ctermfg=1 guifg=Red
match M1 /local/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end'])
hi @tshl.high ctermbg=4 guibg=Blue
hi @tshl.left ctermbg=4 guibg=Blue
hi @tshl.low cterm=bold gui=bold
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = 'n'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', 'end', -1)
call cursor(5, 2)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'x = x + 1'])
hi @tshl.call ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low ctermfg=1 guifg=Red
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'o'
hi M2 ctermbg=4 guibg=Blue
2match M2 /a/
call cursor(3, 5)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'return { name = "n", n = 3 }', '-- only a comment'])
hi @tshl.bin guibg=Blue
hi @tshl.low ctermbg=4 guibg=Blue
hi @tshl.name ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'a'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /\<x\>/
call cursor(1, 1)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('vje', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'return { name = "n", n = 3 }', '-- only a comment'])
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.name cterm=reverse gui=reverse
hi @tshl.bin cterm=underline gui=underline
hi @tshl.cap cterm=underline gui=underline
hi @tshl.call ctermbg=4 guibg=Blue cterm=bold gui=bold
hi CurSearch cterm=reverse gui=reverse
hi M1 guibg=Blue
call matchadd('M1', '\<x\>', 20)
call cursor(2, 2)
call feedkeys('V', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)', '-- only a comment'])
hi @tshl.name ctermfg=1 guifg=Red
hi @tshl.left ctermfg=1 guifg=Red
hi @tshl.bin guibg=Blue
hi @tshl.high guibg=Blue
hi @tshl.call guibg=Blue
set hls | let @/ = 'n'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', 'n', 20)
call cursor(4, 1)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end'])
hi @tshl.bin cterm=bold gui=bold
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.name cterm=bold gui=bold
set hls | let @/ = 'local'
hi M1 cterm=underline gui=underline
match M1 /end/
hi M2 ctermfg=1 guifg=Red
2match M2 /--.*/
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }'])
hi @tshl.name cterm=reverse gui=reverse
hi @tshl.left ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.cap cterm=reverse gui=reverse
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 cterm=reverse gui=reverse
match M1 /o/
hi M2 guibg=Blue
2match M2 /a/
call cursor(5, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment'])
hi @tshl.bin cterm=italic gui=italic
hi @tshl.low guibg=Blue
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /\<x\>/
call cursor(1, 12)
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.call ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high ctermfg=1 guifg=Red
hi @tshl.left guibg=Blue
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /end/
call cursor(1, 1)
hi clear Visual | hi Visual ctermfg=1 guifg=Red
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'x = x + 1'])
hi @tshl.high cterm=underline gui=underline
hi @tshl.low ctermfg=1 guifg=Red
hi @tshl.cap ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = 'l'
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /["']/
call cursor(5, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'x = x + 1', 'return { name = "n", n = 3 }'])
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high ctermbg=4 guibg=Blue
hi @tshl.call cterm=reverse gui=reverse
hi @tshl.cap guibg=Blue
hi clear Search | hi Search guibg=Blue
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)', '-- only a comment'])
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.name guibg=Blue
hi clear Search | hi Search ctermbg=4 guibg=Blue
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'if x == 10 then y = ''z'' end'])
hi @tshl.left ctermbg=4 guibg=Blue
hi @tshl.high cterm=bold gui=bold
hi @tshl.low cterm=italic gui=italic
hi CurSearch ctermbg=4 guibg=Blue
hi M1 ctermbg=4 guibg=Blue
match M1 /1/
hi M2 cterm=underline gui=underline
2match M2 /end/
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'x = x + 1', 'for i = 1, 100 do print(i) end'])
hi @tshl.low ctermfg=1 guifg=Red
hi @tshl.bin ctermbg=4 guibg=Blue
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.high cterm=italic gui=italic
set hls | let @/ = 'a'
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /1/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end'])
hi @tshl.name ctermbg=4 guibg=Blue
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.cap guibg=Blue
hi @tshl.call cterm=bold gui=bold
hi CurSearch ctermfg=1 guifg=Red
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'local', 20)
hi M2 cterm=underline gui=underline
2match M2 /\<x\>/
call cursor(1, 2)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('vj', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.cap ctermbg=4 guibg=Blue
hi @tshl.call cterm=italic gui=italic
hi @tshl.high ctermbg=4 guibg=Blue
hi @tshl.low cterm=bold gui=bold
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = 'l'
hi M1 guibg=Blue
match M1 /a/
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /1/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'x = x + 1', 'if x == 10 then y = ''z'' end'])
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.name cterm=italic gui=italic
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search ctermfg=1 guifg=Red
hi CurSearch ctermbg=4 guibg=Blue
hi M1 guibg=Blue
match M1 /\<x\>/
call cursor(2, 12)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('vl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'o'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /l/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'x = x + 1'])
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low ctermfg=1 guifg=Red
set hls | let @/ = 'a'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', '["'']', 10)
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.left cterm=italic gui=italic
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.name ctermfg=1 guifg=Red
set hls | let @/ = '1'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /n/
call cursor(1, 20)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', 'x = x + 1'])
hi @tshl.cap ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.name cterm=reverse gui=reverse
set hls | let @/ = '--.*'
hi M2 ctermbg=4 guibg=Blue
2match M2 /end/
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.bin ctermbg=4 guibg=Blue
hi @tshl.cap cterm=bold gui=bold
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.call cterm=underline gui=underline
set hls | let @/ = '1'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', '\<x\>', 0)
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.name guibg=Blue
hi @tshl.call cterm=underline gui=underline
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high cterm=reverse gui=reverse
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'l'
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end'])
hi @tshl.high ctermbg=4 guibg=Blue
hi @tshl.left cterm=underline gui=underline
hi @tshl.bin cterm=underline gui=underline
hi @tshl.call cterm=italic gui=italic
hi @tshl.low cterm=reverse gui=reverse
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = '["'']'
hi M1 ctermbg=4 guibg=Blue
match M1 /a/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end'])
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.high cterm=bold gui=bold
hi @tshl.name ctermbg=4 guibg=Blue
hi @tshl.low guibg=Blue
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = 'n'
hi M1 cterm=underline gui=underline
match M1 /--.*/
call cursor(2, 5)
call feedkeys('v3l', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.bin cterm=reverse gui=reverse
hi @tshl.left ctermfg=1 guifg=Red
hi @tshl.high cterm=underline gui=underline
hi @tshl.low guibg=Blue
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '["'']'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', 'a', -1)
call cursor(1, 1)
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment'])
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.bin guibg=Blue
hi @tshl.cap ctermfg=1 guifg=Red
hi clear Search | hi Search guibg=Blue
set hls | let @/ = '--.*'
hi M1 cterm=underline gui=underline
match M1 /l/
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.high cterm=bold gui=bold
hi @tshl.left ctermfg=1 guifg=Red
hi @tshl.call cterm=italic gui=italic
hi CurSearch cterm=reverse gui=reverse
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'if x == 10 then y = ''z'' end'])
hi @tshl.call guibg=Blue
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left cterm=reverse gui=reverse
hi @tshl.name guibg=Blue
hi @tshl.cap cterm=bold gui=bold
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '\<x\>', 10)
hi M2 ctermfg=1 guifg=Red
2match M2 /l/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'x = x + 1', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }'])
hi @tshl.call cterm=underline gui=underline
hi @tshl.bin guibg=Blue
hi @tshl.cap guibg=Blue
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /l/
hi M2 ctermfg=1 guifg=Red
2match M2 /l/
call cursor(4, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', '-- only a comment', 'print(''a'', 42, y)'])
hi @tshl.low ctermbg=4 guibg=Blue
hi @tshl.left guibg=Blue
set hls | let @/ = 'a'
call cursor(1, 12)
hi clear Visual | hi Visual ctermbg=4 guibg=Blue
call feedkeys('\<C-v>jl', 'xt')
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'x = x + 1'])
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.low ctermfg=1 guifg=Red
hi clear Search | hi Search guibg=Blue
set hls | let @/ = 'n'
hi M2 ctermfg=1 guifg=Red
2match M2 /a/
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end'])
hi @tshl.bin cterm=bold gui=bold
hi @tshl.high ctermbg=4 guibg=Blue
hi @tshl.cap cterm=underline gui=underline
hi @tshl.name ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 7, 'hl_group': 'H1', 'priority': 80})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue
set hls | let @/ = 'local'
hi M1 cterm=reverse gui=reverse
match M1 /["']/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.bin cterm=bold gui=bold
hi @tshl.call ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 6, 'hl_group': 'H2', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 19, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 4, {'end_col': 14, 'hl_group': 'H1', 'priority': 80})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermbg=4 guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = 'end'
hi M1 ctermfg=1 guifg=Red
match M1 /\<x\>/
hi M2 ctermfg=1 guifg=Red
2match M2 /a/
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.left cterm=underline gui=underline
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.high guibg=Blue
hi @tshl.bin cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 11, 'hl_group': 'Todo', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 3, 'hl_group': 'H2', 'priority': 110})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 cterm=underline gui=underline
hi clear Search | hi Search guibg=Blue
set hls | let @/ = '\<x\>'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', '\<x\>', 0)
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.low cterm=underline gui=underline
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.cap cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 9, 'hl_group': 'H2', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 9, 'hl_group': 'H2', 'priority': 90})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 9, 'hl_group': 'H2', 'priority': 110})
hi H1 cterm=underline gui=underline
hi H2 ctermbg=4 guibg=Blue
set hls | let @/ = 'local'
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', 'x = x + 1'])
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.call guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 2, {'end_col': 10, 'hl_group': 'Todo', 'priority': 0})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=reverse gui=reverse
hi CurSearch cterm=underline gui=underline
set hls | let @/ = '1'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', 'o', 10)
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.low guibg=Blue
hi @tshl.left ctermfg=1 guifg=Red
hi @tshl.name guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 6, {'end_col': 13, 'hl_group': 'Todo', 'priority': 130})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 9, 'hl_group': 'Search', 'priority': 90})
hi H1 cterm=reverse gui=reverse
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'n'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /["']/
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /end/
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', '-- only a comment', 'for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.name ctermfg=1 guifg=Red
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.high guibg=Blue
hi @tshl.low guibg=Blue
hi @tshl.left guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 8, 'hl_group': 'H2'})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '\<x\>'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', 'a', 10)
hi M2 ctermbg=4 guibg=Blue
2match M2 /local/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', 'x = x + 1'])
hi @tshl.bin ctermbg=4 guibg=Blue
hi @tshl.left guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 11, 'hl_group': 'Todo', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 8, 'hl_group': 'Todo', 'priority': 90})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 5, {'end_col': 15, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue
set hls | let @/ = 'a'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /l/
hi M2 ctermbg=4 guibg=Blue
2match M2 /end/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1'])
hi @tshl.call ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.name cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 3, {'end_col': 4, 'hl_group': 'Search', 'priority': 121})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 14, 'hl_group': 'Todo', 'priority': 121})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=reverse gui=reverse
hi M1 cterm=reverse gui=reverse
match M1 /o/
call cursor(4, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', '-- only a comment'])
hi @tshl.high ctermbg=4 guibg=Blue
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.call ctermfg=1 guifg=Red
hi @tshl.name ctermbg=4 guibg=Blue
hi @tshl.cap cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 5, {'end_col': 12, 'hl_group': 'H2', 'priority': 79})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 guibg=Blue
hi CurSearch cterm=underline gui=underline
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '--.*', 10)
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /l/
call cursor(5, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment'])
hi @tshl.bin cterm=underline gui=underline
hi @tshl.left ctermfg=1 guifg=Red
hi @tshl.name cterm=reverse gui=reverse
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 11, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 13, 'hl_group': 'H1', 'priority': 130})
hi H1 cterm=reverse gui=reverse
hi H2 guibg=Blue
set hls | let @/ = '["'']'
hi M2 guibg=Blue
2match M2 /l/
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end'])
hi @tshl.name ctermbg=4 guibg=Blue
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 3, 'hl_group': 'Todo', 'priority': 95})
hi H1 ctermbg=4 guibg=Blue
hi H2 cterm=reverse gui=reverse
hi clear Search | hi Search cterm=underline gui=underline
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /local/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.bin ctermbg=4 guibg=Blue
hi @tshl.left guibg=Blue
hi @tshl.low cterm=italic gui=italic
hi @tshl.call ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 6, 'hl_group': 'Todo', 'priority': 79})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 15, 'hl_group': 'Todo', 'priority': 121})
hi H1 cterm=reverse gui=reverse
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'n'
hi M2 ctermfg=1 guifg=Red
2match M2 /["']/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.left ctermbg=4 guibg=Blue
hi @tshl.cap cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 20, 'hl_group': 'H2', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 4, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 18, 'hl_group': 'Todo', 'priority': 90})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue
set hls | let @/ = '["'']'
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.high cterm=underline gui=underline
hi @tshl.cap guibg=Blue
hi @tshl.low cterm=underline gui=underline
hi @tshl.name cterm=reverse gui=reverse
hi @tshl.call ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 2, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'n'
hi M1 cterm=underline gui=underline
match M1 /local/
hi M2 ctermbg=4 guibg=Blue
2match M2 /1/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set nu
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.name cterm=reverse gui=reverse
hi @tshl.high cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 10, 'hl_group': 'Search', 'priority': 100})
hi H1 guibg=Blue
hi H2 ctermbg=4 guibg=Blue
hi M1 cterm=underline gui=underline
call matchadd('M1', '["'']', 10)
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end'])
hi @tshl.high cterm=italic gui=italic
hi @tshl.left cterm=reverse gui=reverse
hi @tshl.cap guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 4, 'hl_group': 'H1', 'priority': 79})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 3, {'end_col': 5, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 6, {'end_col': 16, 'hl_group': 'H1', 'priority': 95})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'o'
hi M1 ctermbg=4 guibg=Blue
match M1 /--.*/
hi M2 cterm=underline gui=underline
2match M2 /o/
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment'])
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 6, 'hl_group': 'H2', 'priority': 130})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 3, 'hl_group': 'Search'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue
hi M1 ctermbg=4 guibg=Blue
match M1 /n/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'x = x + 1', 'return { name = "n", n = 3 }'])
hi @tshl.left cterm=reverse gui=reverse
hi @tshl.call guibg=Blue
hi @tshl.high guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 4, 3, {'end_col': 7, 'hl_group': 'H1', 'priority': 121})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 2, {'end_col': 7, 'hl_group': 'Search', 'priority': 79})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=reverse gui=reverse
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi M1 cterm=reverse gui=reverse
match M1 /\<x\>/
call cursor(5, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'print(''a'', 42, y)'])
hi @tshl.cap guibg=Blue
hi @tshl.low cterm=underline gui=underline
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 2, {'end_col': 3, 'hl_group': 'Todo', 'priority': 90})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 9, 'hl_group': 'H1', 'priority': 80})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 9, 'hl_group': 'H1', 'priority': 100})
hi H1 cterm=reverse gui=reverse
hi H2 ctermbg=4 guibg=Blue
set hls | let @/ = 'end'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '--.*', 0)
call cursor(3, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set nu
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
call setline(1, ['for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }'])
hi @tshl.name ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.call ctermfg=1 guifg=Red
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 18, 'hl_group': 'Todo', 'priority': 79})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 2, 'hl_group': 'H2', 'priority': 95})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = 'n'
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /\<x\>/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }'])
hi @tshl.left ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low cterm=underline gui=underline
hi @tshl.cap cterm=reverse gui=reverse
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 14, 'hl_group': 'Todo', 'priority': 79})
hi H1 cterm=underline gui=underline
hi H2 ctermfg=1 guifg=Red
set hls | let @/ = '["'']'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', '\<x\>', 20)
call cursor(3, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'x = x + 1', '-- only a comment', 'return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end'])
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.call guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 5, {'end_col': 9, 'hl_group': 'Todo', 'priority': 79})
silent! call nvim_buf_set_extmark(0, g:ns, 4, 3, {'end_col': 5, 'hl_group': 'Todo', 'priority': 121})
hi H1 guibg=Blue
hi H2 ctermbg=4 guibg=Blue
hi CurSearch cterm=underline gui=underline
hi M2 cterm=reverse gui=reverse
2match M2 /o/
call cursor(3, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.low cterm=underline gui=underline
hi @tshl.name ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left guibg=Blue
hi @tshl.cap cterm=reverse gui=reverse
hi @tshl.high guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 11, 'hl_group': 'H1'})
hi H1 cterm=underline gui=underline
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = '\<x\>'
hi M1 guibg=Blue
match M1 /a/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment'])
hi @tshl.left cterm=italic gui=italic
hi @tshl.call ctermfg=1 guifg=Red
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.name ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 4, 3, {'end_col': 10, 'hl_group': 'Search', 'priority': 79})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 16, 'hl_group': 'Search', 'priority': 120})
hi H1 guibg=Blue
hi H2 cterm=reverse gui=reverse
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermfg=1 guifg=Red
hi M1 cterm=underline gui=underline
match M1 /\<x\>/
call cursor(5, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }'])
hi @tshl.bin guibg=Blue
hi @tshl.name ctermfg=1 guifg=Red
hi @tshl.cap guibg=Blue
hi @tshl.low guibg=Blue
hi @tshl.high guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 4, 'hl_group': 'Todo', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 5, 'hl_group': 'Todo', 'priority': 79})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 10, 'hl_group': 'H2', 'priority': 95})
hi H1 ctermbg=4 guibg=Blue
hi H2 guibg=Blue
hi clear Search | hi Search ctermfg=1 guifg=Red
hi CurSearch guibg=Blue
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', 'l', 10)
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment'])
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.cap ctermbg=4 guibg=Blue
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 7, 'hl_group': 'H1', 'priority': 130})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 3, {'end_col': 8, 'hl_group': 'Search', 'priority': 95})
hi H1 guibg=Blue
hi H2 ctermfg=1 guifg=Red
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
call cursor(3, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.bin cterm=italic gui=italic
hi @tshl.low cterm=italic gui=italic
hi @tshl.cap ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 4, {'end_col': 9, 'hl_group': 'H2', 'priority': 79})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 8, 'hl_group': 'Todo', 'priority': 130})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 12, 'hl_group': 'Search', 'priority': 100})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'local'
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.cap guibg=Blue
hi @tshl.name ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left ctermbg=4 guibg=Blue
hi @tshl.bin cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 9, 'hl_group': 'Search', 'priority': 80})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'a'
hi M1 cterm=reverse gui=reverse
match M1 /["']/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.left ctermbg=4 guibg=Blue
hi @tshl.call ctermbg=4 guibg=Blue
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.name ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 13, 'hl_group': 'Todo', 'priority': 85})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue
hi CurSearch cterm=underline gui=underline
set hls | let @/ = '["'']'
hi M2 cterm=reverse gui=reverse
2match M2 /n/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment'])
hi @tshl.cap cterm=reverse gui=reverse
hi @tshl.name ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 8, 'hl_group': 'H1', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 1, {'end_col': 6, 'hl_group': 'Search'})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermfg=1 guifg=Red
set hls | let @/ = '1'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /--.*/
hi M2 guibg=Blue
2match M2 /o/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end'])
hi @tshl.left ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=bold gui=bold
hi @tshl.cap ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 2, {'end_col': 4, 'hl_group': 'H1', 'priority': 121})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 9, 'hl_group': 'Todo'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search cterm=underline gui=underline
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '\<x\>', 20)
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /n/
call cursor(3, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment'])
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.name cterm=italic gui=italic
hi @tshl.cap ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 5, {'end_col': 14, 'hl_group': 'H2', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 6, {'end_col': 17, 'hl_group': 'Search', 'priority': 79})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 6, {'end_col': 13, 'hl_group': 'H1', 'priority': 90})
hi H1 cterm=underline gui=underline
hi H2 cterm=reverse gui=reverse
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = '["'']'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', 'a', 0)
hi M2 guibg=Blue
2match M2 /o/
call cursor(4, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.left ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.call ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 13, 'hl_group': 'Todo', 'priority': 100})
hi H1 cterm=reverse gui=reverse
hi H2 ctermfg=1 guifg=Red
call cursor(4, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.high ctermfg=1 guifg=Red
hi @tshl.cap cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 15, 'hl_group': 'Todo', 'priority': 80})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 14, 'hl_group': 'H2', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 1, {'end_col': 3, 'hl_group': 'H1', 'priority': 80})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 guibg=Blue
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = '--.*'
hi M2 guibg=Blue
2match M2 /\<x\>/
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end'])
hi @tshl.high ctermfg=1 guifg=Red
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.cap cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 6, {'end_col': 8, 'hl_group': 'Search', 'priority': 110})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = '["'']'
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'x = x + 1'])
hi @tshl.call ctermbg=4 guibg=Blue
hi @tshl.name cterm=reverse gui=reverse
hi @tshl.low guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 13, 'hl_group': 'H2', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 5, 'hl_group': 'H1', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 9, 'hl_group': 'H2'})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue
set hls | let @/ = '1'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /1/
hi M2 cterm=reverse gui=reverse
2match M2 /--.*/
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', '-- only a comment', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)'])
hi @tshl.bin ctermbg=4 guibg=Blue
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 4, 6, {'end_col': 14, 'hl_group': 'Search', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 0, {'end_col': 5, 'hl_group': 'Search', 'priority': 85})
hi H1 cterm=underline gui=underline
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search ctermfg=1 guifg=Red
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end'])
hi @tshl.high cterm=bold gui=bold
hi @tshl.cap ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.call cterm=italic gui=italic
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 13, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 8, {'end_col': 18, 'hl_group': 'H1', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 10, 'hl_group': 'H2', 'priority': 130})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermbg=4 guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'o'
hi M1 cterm=reverse gui=reverse
match M1 /1/
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment', 'return { name = "n", n = 3 }', 'x = x + 1'])
hi @tshl.low guibg=Blue
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.name cterm=underline gui=underline
hi @tshl.bin cterm=bold gui=bold
hi @tshl.call cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 6, {'end_col': 17, 'hl_group': 'H2', 'priority': 85})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=underline gui=underline
set hls | let @/ = 'l'
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '1', 0)
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', '-- only a comment', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }'])
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.name cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 10, 'hl_group': 'H1', 'priority': 79})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
call cursor(5, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment'])
hi @tshl.call cterm=bold gui=bold
hi @tshl.cap cterm=underline gui=underline
hi @tshl.high cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 1, {'end_col': 2, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 6, {'end_col': 12, 'hl_group': 'H1', 'priority': 5000})
hi H1 guibg=Blue
hi H2 guibg=Blue
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = 'local'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', 'n', -1)
call cursor(4, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', '-- only a comment', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }'])
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.left cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 3, {'end_col': 10, 'hl_group': 'Todo', 'priority': 0})
hi H1 cterm=reverse gui=reverse
hi H2 ctermfg=1 guifg=Red
hi CurSearch guibg=Blue
set hls | let @/ = '--.*'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '["'']', 10)
call cursor(4, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.bin cterm=italic gui=italic
hi @tshl.low ctermfg=1 guifg=Red
hi @tshl.high cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 7, 'hl_group': 'Search', 'priority': 120})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue
hi CurSearch guibg=Blue
set hls | let @/ = '--.*'
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)'])
hi @tshl.high guibg=Blue
hi @tshl.name cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 11, 'hl_group': 'Search', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 15, 'hl_group': 'H2', 'priority': 85})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = '--.*'
hi M1 guibg=Blue
call matchadd('M1', '["'']', 0)
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.name ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.call guibg=Blue
hi @tshl.left cterm=underline gui=underline
hi @tshl.low cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 14, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 4, {'end_col': 16, 'hl_group': 'H2', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 15, 'hl_group': 'H1', 'priority': 100})
hi H1 ctermbg=4 guibg=Blue
hi H2 guibg=Blue
set hls | let @/ = 'end'
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'return { name = "n", n = 3 }'])
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.left guibg=Blue
hi @tshl.name ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.cap cterm=reverse gui=reverse
hi @tshl.low cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 6, 'hl_group': 'Todo', 'priority': 121})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 7, 'hl_group': 'H2', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 9, 'hl_group': 'H1'})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'n'
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment'])
hi @tshl.left cterm=underline gui=underline
hi @tshl.name cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 15, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 17, 'hl_group': 'Search', 'priority': 101})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 guifg=Red
set hls | let @/ = '\<x\>'
hi M1 ctermbg=4 guibg=Blue
match M1 /o/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', '-- only a comment'])
hi @tshl.bin cterm=italic gui=italic
hi @tshl.call guibg=Blue
hi @tshl.cap cterm=italic gui=italic
hi @tshl.name ctermfg=1 guifg=Red
hi @tshl.high ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 4, 6, {'end_col': 12, 'hl_group': 'Search', 'priority': 130})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 9, 'hl_group': 'H1', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 4, 6, {'end_col': 10, 'hl_group': 'Todo', 'priority': 100})
hi H1 guibg=Blue
hi H2 cterm=underline gui=underline
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = 'local'
hi M1 ctermbg=4 guibg=Blue
match M1 /end/
hi M2 cterm=underline gui=underline
2match M2 /n/
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1', '-- only a comment'])
hi @tshl.left guibg=Blue
hi @tshl.low ctermbg=4 guibg=Blue
hi @tshl.high cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 10, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 4, 8, {'end_col': 17, 'hl_group': 'H1', 'priority': 130})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search guibg=Blue
set hls | let @/ = '1'
hi M1 cterm=underline gui=underline
match M1 /["']/
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /\<x\>/
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'for i = 1, 100 do print(i) end', '-- only a comment', 'print(''a'', 42, y)'])
hi @tshl.call ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.cap cterm=bold gui=bold
hi @tshl.bin cterm=bold gui=bold
hi @tshl.name cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 8, {'end_col': 12, 'hl_group': 'Todo', 'priority': 130})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 7, {'end_col': 17, 'hl_group': 'H1', 'priority': 79})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = '--.*'
hi M1 ctermbg=4 guibg=Blue
match M1 /o/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment'])
hi @tshl.cap cterm=bold gui=bold
hi @tshl.left ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 18, 'hl_group': 'H1', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 4, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 11, 'hl_group': 'Todo', 'priority': 80})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 cterm=underline gui=underline
match M1 /l/
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'x = x + 1', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end'])
hi @tshl.low cterm=italic gui=italic
hi @tshl.call cterm=reverse gui=reverse
hi @tshl.name cterm=underline gui=underline
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 1, 'hl_group': 'Search', 'priority': 79})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '\<x\>'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'a', 10)
hi M2 guibg=Blue
2match M2 /end/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)'])
hi @tshl.high ctermbg=4 guibg=Blue
hi @tshl.low ctermbg=4 guibg=Blue
hi @tshl.cap cterm=reverse gui=reverse
hi @tshl.name cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 9, 'hl_group': 'Todo', 'priority': 95})
hi H1 cterm=reverse gui=reverse
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '\<x\>'
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end', 'if x == 10 then y = ''z'' end', 'x = x + 1', '-- only a comment'])
hi @tshl.left guibg=Blue
hi @tshl.name cterm=bold gui=bold
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.call cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 6, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 4, {'end_col': 16, 'hl_group': 'Search', 'priority': 101})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 3, {'end_col': 15, 'hl_group': 'Todo', 'priority': 90})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=reverse gui=reverse
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = 'o'
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', '-- only a comment'])
hi @tshl.name cterm=underline gui=underline
hi @tshl.high cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 5, 'hl_group': 'Todo', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 8, 'hl_group': 'H1', 'priority': 90})
hi H1 guibg=Blue
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search cterm=reverse gui=reverse
hi CurSearch guibg=Blue
hi M1 guibg=Blue
call matchadd('M1', '["'']', 0)
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', '-- only a comment', 'x = x + 1'])
hi @tshl.high guibg=Blue
hi @tshl.name cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 9, 'hl_group': 'Search', 'priority': 121})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 12, 'hl_group': 'H1', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 7, 'hl_group': 'H2', 'priority': 95})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=1 guifg=Red
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = 'local'
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment'])
hi @tshl.bin cterm=underline gui=underline
hi @tshl.name ctermbg=4 guibg=Blue
hi @tshl.left ctermbg=4 guibg=Blue
hi @tshl.low cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 4, {'end_col': 11, 'hl_group': 'Search', 'priority': 101})
hi H1 cterm=underline gui=underline
hi H2 cterm=underline gui=underline
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = '\<x\>'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', 'end', 10)
hi M2 guibg=Blue
2match M2 /n/
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1'])
hi @tshl.bin cterm=underline gui=underline
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.name ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 9, 'hl_group': 'H1', 'priority': 80})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 9, 'hl_group': 'H1', 'priority': 95})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = 'n'
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.left ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low guibg=Blue
hi @tshl.call cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 8, 'hl_group': 'H2', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 6, 'hl_group': 'H2', 'priority': 130})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 8, 'hl_group': 'H1', 'priority': 101})
hi H1 ctermbg=4 guibg=Blue
hi H2 cterm=reverse gui=reverse
set hls | let @/ = '\<x\>'
hi M1 cterm=reverse gui=reverse
match M1 /local/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end', '-- only a comment', 'for i = 1, 100 do print(i) end'])
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.name ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.left ctermfg=1 guifg=Red
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.low cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 2, {'end_col': 5, 'hl_group': 'H2'})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=underline gui=underline
hi CurSearch cterm=reverse gui=reverse
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', 'local', 0)
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', '-- only a comment'])
hi @tshl.left cterm=italic gui=italic
hi @tshl.high ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 4, 0, {'end_col': 2, 'hl_group': 'Todo', 'priority': 80})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 8, {'end_col': 9, 'hl_group': 'Todo', 'priority': 95})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'end'
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }'])
hi @tshl.call cterm=italic gui=italic
hi @tshl.name guibg=Blue
hi @tshl.left ctermfg=1 guifg=Red
hi @tshl.bin guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 4, {'end_col': 5, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 0, {'end_col': 5, 'hl_group': 'Search', 'priority': 79})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search guibg=Blue
set hls | let @/ = '--.*'
hi M1 cterm=underline gui=underline
call matchadd('M1', 'a', 20)
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'print(''a'', 42, y)', 'x = x + 1', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.name cterm=reverse gui=reverse
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left cterm=underline gui=underline
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.high ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 7, 'hl_group': 'H1', 'priority': 80})
hi H1 cterm=underline gui=underline
hi H2 guibg=Blue
set hls | let @/ = 'l'
hi M1 ctermbg=4 guibg=Blue
match M1 /1/
hi M2 ctermfg=1 guifg=Red
2match M2 /local/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', '-- only a comment', 'local x = "hello world" -- a comment', 'return { name = "n", n = 3 }'])
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.left ctermfg=1 guifg=Red
hi @tshl.low ctermfg=1 guifg=Red
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.cap guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 1, {'end_col': 6, 'hl_group': 'H1', 'priority': 80})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 cterm=underline gui=underline
set hls | let @/ = 'local'
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'x = x + 1', 'print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment'])
hi @tshl.bin cterm=bold gui=bold
hi @tshl.cap cterm=bold gui=bold
hi @tshl.left guibg=Blue
hi @tshl.name guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 8, 'hl_group': 'Search', 'priority': 80})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 4, {'end_col': 12, 'hl_group': 'Search', 'priority': 85})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 guibg=Blue
set hls | let @/ = '["'']'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /--.*/
hi M2 cterm=underline gui=underline
2match M2 /a/
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.left ctermbg=4 guibg=Blue
hi @tshl.high ctermfg=1 guifg=Red
hi @tshl.call guibg=Blue
hi @tshl.name ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 6, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 14, 'hl_group': 'H2', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 9, 'hl_group': 'Todo', 'priority': 95})
hi H1 guibg=Blue
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'o'
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', '-- only a comment', 'x = x + 1'])
hi @tshl.call cterm=italic gui=italic
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.name cterm=underline gui=underline
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 8, {'end_col': 17, 'hl_group': 'Todo', 'priority': 95})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermbg=4 guibg=Blue
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'a'
hi M1 cterm=reverse gui=reverse
match M1 /["']/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)'])
hi @tshl.cap cterm=bold gui=bold
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin ctermbg=4 guibg=Blue
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 4, {'end_col': 13, 'hl_group': 'Search', 'priority': 79})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 16, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 7, {'end_col': 15, 'hl_group': 'Todo', 'priority': 121})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 cterm=underline gui=underline
call matchadd('M1', '1', 20)
hi M2 cterm=reverse gui=reverse
2match M2 /local/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment'])
hi @tshl.low ctermbg=4 guibg=Blue
hi @tshl.name ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.cap cterm=italic gui=italic
hi @tshl.left ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 15, 'hl_group': 'H2', 'priority': 130})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 9, 'hl_group': 'Todo', 'priority': 121})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 13, 'hl_group': 'Todo', 'priority': 121})
hi H1 guibg=Blue
hi H2 guibg=Blue
set hls | let @/ = 'l'
hi M2 guibg=Blue
2match M2 /l/
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end'])
hi @tshl.left ctermfg=1 guifg=Red
hi @tshl.low guibg=Blue
hi @tshl.high guibg=Blue
hi @tshl.name cterm=italic gui=italic
hi @tshl.call cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 7, 'hl_group': 'H1', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 8, {'end_col': 15, 'hl_group': 'Search', 'priority': 90})
hi H1 guibg=Blue
hi H2 ctermfg=1 guifg=Red
hi clear Search | hi Search guibg=Blue
hi CurSearch guibg=Blue
set hls | let @/ = '["'']'
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end', 'x = x + 1'])
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.cap cterm=italic gui=italic
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 8, {'end_col': 16, 'hl_group': 'Search', 'priority': 121})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 5, {'end_col': 13, 'hl_group': 'H2', 'priority': 90})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 9, 'hl_group': 'Todo'})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 cterm=underline gui=underline
set hls | let @/ = 'local'
call cursor(4, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end'])
hi @tshl.low guibg=Blue
hi @tshl.bin cterm=italic gui=italic
hi @tshl.name cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 0, {'end_col': 10, 'hl_group': 'H1', 'priority': 95})
hi H1 cterm=underline gui=underline
hi H2 ctermfg=1 guifg=Red
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '\<x\>'
hi M1 cterm=underline gui=underline
match M1 /--.*/
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end'])
hi @tshl.left ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low ctermbg=4 guibg=Blue
hi @tshl.call cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 15, 'hl_group': 'H2', 'priority': 130})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 1, 'hl_group': 'H1', 'priority': 130})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 8, 'hl_group': 'Search', 'priority': 90})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=1 guifg=Red
hi clear Search | hi Search cterm=underline gui=underline
hi CurSearch guibg=Blue
hi M2 guibg=Blue
2match M2 /\<x\>/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment'])
hi @tshl.name cterm=reverse gui=reverse
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.call ctermbg=4 guibg=Blue
hi @tshl.left ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 4, 6, {'end_col': 13, 'hl_group': 'Todo'})
silent! call nvim_buf_set_extmark(0, g:ns, 4, 0, {'end_col': 8, 'hl_group': 'H1', 'priority': 80})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermfg=1 guifg=Red
hi M1 cterm=underline gui=underline
match M1 /a/
call cursor(5, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end'])
hi @tshl.left ctermbg=4 guibg=Blue
hi @tshl.low cterm=italic gui=italic
hi @tshl.name ctermbg=4 guibg=Blue
hi @tshl.call ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 2, {'end_col': 5, 'hl_group': 'H1'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=underline gui=underline
set hls | let @/ = 'o'
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)'])
hi @tshl.left ctermfg=1 guifg=Red
hi @tshl.low cterm=italic gui=italic
hi @tshl.cap ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 3, {'end_col': 8, 'hl_group': 'H1', 'priority': 121})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 1, {'end_col': 3, 'hl_group': 'H2', 'priority': 101})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 5, {'end_col': 14, 'hl_group': 'H1', 'priority': 95})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=underline gui=underline
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = '\<x\>'
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.name cterm=reverse gui=reverse
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 15, 'hl_group': 'Search', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 7, 'hl_group': 'Todo', 'priority': 100})
hi H1 cterm=underline gui=underline
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search cterm=reverse gui=reverse
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.left cterm=underline gui=underline
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=bold gui=bold
hi @tshl.name cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 13, 'hl_group': 'Todo', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 1, 'hl_group': 'Search', 'priority': 121})
hi H1 guibg=Blue
hi H2 ctermfg=1 guifg=Red
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '["'']'
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end'])
hi @tshl.high ctermbg=4 guibg=Blue
hi @tshl.left ctermfg=1 guifg=Red
hi @tshl.cap cterm=bold gui=bold
hi @tshl.name cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 9, 'hl_group': 'Search', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 11, 'hl_group': 'Todo', 'priority': 130})
hi H1 cterm=underline gui=underline
hi H2 cterm=reverse gui=reverse
set hls | let @/ = 'end'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'n', 10)
hi M2 cterm=underline gui=underline
2match M2 /local/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set nu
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
call setline(1, ['for i = 1, 100 do print(i) end'])
hi @tshl.cap guibg=Blue
hi @tshl.bin cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 9, 'hl_group': 'H1', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 9, 'hl_group': 'H2', 'priority': 121})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue
hi M1 cterm=underline gui=underline
call matchadd('M1', 'end', -1)
hi M2 cterm=underline gui=underline
2match M2 /o/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment'])
hi @tshl.bin cterm=italic gui=italic
hi @tshl.name ctermbg=4 guibg=Blue
hi @tshl.call ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 2, {'end_col': 13, 'hl_group': 'Search', 'priority': 101})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'l'
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /o/
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
hi @tshl.left cterm=italic gui=italic
hi @tshl.high ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 15, 'hl_group': 'H1', 'priority': 110})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment', 'for i = 1, 100 do print(i) end', 'local x = "hello world" -- a comment'])
hi @tshl.name cterm=italic gui=italic
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left cterm=reverse gui=reverse
hi @tshl.cap ctermbg=4 guibg=Blue
hi @tshl.call cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 5, {'end_col': 9, 'hl_group': 'Todo', 'priority': 10})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 9, 'hl_group': 'H2', 'priority': 80})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 13, 'hl_group': 'Todo', 'priority': 110})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = 'local'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /--.*/
call cursor(4, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.left ctermfg=1 guifg=Red
hi @tshl.call cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 9, 'hl_group': 'H2', 'priority': 79})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 9, 'hl_group': 'H1', 'priority': 120})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=reverse gui=reverse
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '["'']'
hi M1 ctermfg=1 guifg=Red
match M1 /a/
hi M2 guibg=Blue
2match M2 /a/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'x = x + 1', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)'])
hi @tshl.bin cterm=reverse gui=reverse
hi @tshl.low cterm=underline gui=underline
hi @tshl.call cterm=underline gui=underline
hi @tshl.cap cterm=underline gui=underline
hi @tshl.name ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 6, {'end_col': 14, 'hl_group': 'H2', 'priority': 100})
hi H1 ctermfg=1 guifg=Red
hi H2 guibg=Blue
hi clear Search | hi Search ctermfg=1 guifg=Red
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'n'
hi M1 cterm=underline gui=underline
call matchadd('M1', '1', 10)
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.name ctermfg=1 guifg=Red
hi @tshl.high cterm=underline gui=underline
hi @tshl.cap cterm=italic gui=italic
hi @tshl.call cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 5, 'hl_group': 'Todo', 'priority': 4096})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=underline gui=underline
set hls | let @/ = '--.*'
hi M1 ctermbg=4 guibg=Blue
match M1 /["']/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1', 'if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'return { name = "n", n = 3 }'])
hi @tshl.high ctermbg=4 guibg=Blue
hi @tshl.left cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 6, {'end_col': 10, 'hl_group': 'H1'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=1 guifg=Red
set hls | let @/ = 'local'
hi M1 ctermfg=1 guifg=Red
match M1 /n/
hi M2 ctermbg=4 guibg=Blue
2match M2 /end/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'return { name = "n", n = 3 }'])
hi @tshl.name ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.high cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 14, 'hl_group': 'H1', 'priority': 100})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermfg=1 guifg=Red
hi CurSearch cterm=reverse gui=reverse
set hls | let @/ = 'local'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /1/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'local x = "hello world" -- a comment', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }'])
hi @tshl.left ctermfg=1 guifg=Red
hi @tshl.cap cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 13, 'hl_group': 'Todo', 'priority': 130})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 3, {'end_col': 7, 'hl_group': 'Search', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 13, 'hl_group': 'H2', 'priority': 130})
hi H1 guibg=Blue
hi H2 ctermfg=1 guifg=Red
set hls | let @/ = 'local'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', 'n', 10)
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.name cterm=italic gui=italic
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.low ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 4, 'hl_group': 'H2', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 5, 'hl_group': 'Todo', 'priority': 95})
hi H1 guibg=Blue
hi H2 ctermbg=4 guibg=Blue
set hls | let @/ = 'l'
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'local x = "hello world" -- a comment'])
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.name ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 14, 'hl_group': 'H2', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 6, 'hl_group': 'H2', 'priority': 101})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 13, 'hl_group': 'Search', 'priority': 101})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=underline gui=underline
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = '--.*'
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.name cterm=underline gui=underline
hi @tshl.cap cterm=underline gui=underline
hi @tshl.high ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 8, 'hl_group': 'H1', 'priority': 130})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermbg=4 guibg=Blue
hi M1 cterm=underline gui=underline
match M1 /n/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.cap cterm=reverse gui=reverse
hi @tshl.low guibg=Blue
hi @tshl.high ctermfg=1 guifg=Red
hi @tshl.bin cterm=underline gui=underline
hi @tshl.left cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 9, 'hl_group': 'Todo', 'priority': 120})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermfg=1 guifg=Red
set hls | let @/ = '\<x\>'
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.bin ctermbg=4 guibg=Blue
hi @tshl.high ctermbg=4 guibg=Blue
hi @tshl.name cterm=italic gui=italic
hi @tshl.call cterm=underline gui=underline
hi @tshl.low cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 12, 'hl_group': 'Todo', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 10, 'hl_group': 'H2', 'priority': 120})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end'])
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.name ctermfg=1 guifg=Red
hi @tshl.left cterm=underline gui=underline
hi @tshl.high guibg=Blue
hi @tshl.call guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 0, {'end_col': 7, 'hl_group': 'Todo', 'priority': 80})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi M1 ctermbg=4 guibg=Blue
match M1 /o/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.left ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.call ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 4, 'hl_group': 'H1', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 13, 'hl_group': 'Search', 'priority': 130})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 guifg=Red
hi clear Search | hi Search ctermfg=1 guifg=Red
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', '-- only a comment', 'if x == 10 then y = ''z'' end'])
hi @tshl.name cterm=bold gui=bold
hi @tshl.bin cterm=bold gui=bold
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.call ctermfg=1 guifg=Red
hi @tshl.high cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 9, 'hl_group': 'H2', 'priority': 90})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 17, 'hl_group': 'H2', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 14, 'hl_group': 'Search', 'priority': 85})
hi H1 cterm=reverse gui=reverse
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 cterm=underline gui=underline
match M1 /\<x\>/
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.cap guibg=Blue
hi @tshl.call cterm=bold gui=bold
hi @tshl.high cterm=italic gui=italic
hi @tshl.low cterm=italic gui=italic
hi @tshl.bin cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 18, 'hl_group': 'H1', 'priority': 120})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermfg=1 guifg=Red
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local x = "hello world" -- a comment', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1'])
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.low cterm=underline gui=underline
hi @tshl.bin cterm=italic gui=italic
hi @tshl.call cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 3, 'hl_group': 'H2', 'priority': 121})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 1, {'end_col': 9, 'hl_group': 'Search', 'priority': 80})
hi H1 cterm=reverse gui=reverse
hi H2 guibg=Blue
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = '\<x\>'
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.cap ctermbg=4 guibg=Blue
hi @tshl.name cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 6, 'hl_group': 'Search', 'priority': 120})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue
hi CurSearch guibg=Blue
hi M1 cterm=underline gui=underline
match M1 /n/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.left cterm=italic gui=italic
hi @tshl.call ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.name ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 3, 'hl_group': 'Search', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 17, 'hl_group': 'Search', 'priority': 120})
hi H1 ctermbg=4 guibg=Blue
hi H2 cterm=underline gui=underline
set hls | let @/ = 'a'
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'return { name = "n", n = 3 }'])
hi @tshl.call cterm=reverse gui=reverse
hi @tshl.cap ctermbg=4 guibg=Blue
hi @tshl.high guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 9, 'hl_group': 'Todo', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 9, 'hl_group': 'Search', 'priority': 100})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'n'
hi M2 cterm=reverse gui=reverse
2match M2 /end/
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set nu
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end', 'local x = "hello world" -- a comment'])
hi @tshl.name ctermbg=4 guibg=Blue
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.left cterm=italic gui=italic
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 2, {'end_col': 12, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermbg=4 guibg=Blue
hi M1 guibg=Blue
call matchadd('M1', 'local', -1)
call cursor(3, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', 'if x == 10 then y = ''z'' end', 'print(''a'', 42, y)'])
hi @tshl.name ctermfg=1 guifg=Red
hi @tshl.bin cterm=bold gui=bold
hi @tshl.high cterm=underline gui=underline
hi @tshl.call guibg=Blue
hi @tshl.left guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 4, 7, {'end_col': 13, 'hl_group': 'H1', 'priority': 121})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 4, {'end_col': 16, 'hl_group': 'H2'})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue
hi M1 cterm=reverse gui=reverse
match M1 /--.*/
hi M2 ctermbg=4 guibg=Blue
2match M2 /end/
call cursor(5, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.cap ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.name guibg=Blue
hi @tshl.bin cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 9, 'hl_group': 'H1', 'priority': 101})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 9, 'hl_group': 'H1', 'priority': 100})
hi H1 guibg=Blue
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /\<x\>/
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'x = x + 1'])
hi @tshl.low cterm=italic gui=italic
hi @tshl.call cterm=italic gui=italic
hi @tshl.left cterm=italic gui=italic
hi @tshl.bin cterm=reverse gui=reverse
hi @tshl.high cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 6, 'hl_group': 'H1'})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=reverse gui=reverse
set hls | let @/ = '["'']'
hi M1 guibg=Blue
match M1 /local/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', '-- only a comment'])
hi @tshl.low ctermfg=1 guifg=Red
hi @tshl.call ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 8, 'hl_group': 'H1', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 13, 'hl_group': 'H1', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 15, 'hl_group': 'H2', 'priority': 100})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermfg=1 guifg=Red
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = 'end'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', '\<x\>', 0)
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', 'x = x + 1', 'if x == 10 then y = ''z'' end'])
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.call cterm=underline gui=underline
hi @tshl.name cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 6, 'hl_group': 'H2', 'priority': 110})
hi H1 cterm=reverse gui=reverse
hi H2 guibg=Blue
set hls | let @/ = 'l'
hi M1 guibg=Blue
match M1 /end/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.high cterm=underline gui=underline
hi @tshl.cap cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 19, 'hl_group': 'Search', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 12, 'hl_group': 'H1', 'priority': 100})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '\<x\>'
hi M2 cterm=underline gui=underline
2match M2 /\<x\>/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end'])
hi @tshl.name cterm=underline gui=underline
hi @tshl.call ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.left ctermfg=1 guifg=Red
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 7, {'end_col': 16, 'hl_group': 'Todo', 'priority': 0})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 3, {'end_col': 7, 'hl_group': 'Todo', 'priority': 121})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 ctermbg=4 guibg=Blue
match M1 /n/
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.cap ctermbg=4 guibg=Blue
hi @tshl.name cterm=underline gui=underline
hi @tshl.left cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 15, 'hl_group': 'Search', 'priority': 90})
hi H1 guibg=Blue
hi H2 guibg=Blue
hi M1 ctermbg=4 guibg=Blue
match M1 /end/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', '-- only a comment', 'x = x + 1', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)'])
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.cap cterm=reverse gui=reverse
hi @tshl.low cterm=underline gui=underline
hi @tshl.call cterm=italic gui=italic
hi @tshl.name cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 4, 3, {'end_col': 4, 'hl_group': 'H1', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 9, 'hl_group': 'H1', 'priority': 80})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 5, {'end_col': 9, 'hl_group': 'Todo', 'priority': 80})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'n'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', '1', 20)
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
set list
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'if x == 10 then y = ''z'' end'])
hi @tshl.low guibg=Blue
hi @tshl.left cterm=italic gui=italic
hi @tshl.cap guibg=Blue
hi @tshl.call guibg=Blue
hi @tshl.name ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 13, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 7, 'hl_group': 'H2', 'priority': 90})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 15, 'hl_group': 'H1', 'priority': 120})
hi H1 cterm=reverse gui=reverse
hi H2 ctermfg=1 guifg=Red
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', 'n', 20)
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'if x == 10 then y = ''z'' end', 'print(''a'', 42, y)'])
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.name ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 2, {'end_col': 13, 'hl_group': 'Search', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 8, 'hl_group': 'Todo', 'priority': 101})
hi H1 cterm=underline gui=underline
hi H2 cterm=underline gui=underline
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'end'
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.name guibg=Blue
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.low cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 11, 'hl_group': 'Todo', 'priority': 85})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=1 guifg=Red
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', '\<x\>', 20)
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /o/
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'print(''a'', 42, y)'])
hi @tshl.bin cterm=bold gui=bold
hi @tshl.cap guibg=Blue
hi @tshl.left cterm=reverse gui=reverse
hi @tshl.name ctermfg=1 guifg=Red
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 13, 'hl_group': 'H1', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 7, 'hl_group': 'H2', 'priority': 95})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'n'
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'for i = 1, 100 do print(i) end'])
hi @tshl.high cterm=underline gui=underline
hi @tshl.bin cterm=reverse gui=reverse
hi @tshl.left cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 6, 'hl_group': 'Search', 'priority': 80})
hi H1 ctermbg=4 guibg=Blue
hi H2 cterm=underline gui=underline
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = 'l'
call cursor(1, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.call cterm=underline gui=underline
hi @tshl.left guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 11, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 12, 'hl_group': 'H1', 'priority': 80})
hi H1 cterm=underline gui=underline
hi H2 guibg=Blue
hi clear Search | hi Search ctermbg=4 guibg=Blue
set hls | let @/ = 'l'
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.name guibg=Blue
hi @tshl.high cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 8, 'hl_group': 'H1', 'priority': 120})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=1 guifg=Red
hi clear Search | hi Search cterm=reverse gui=reverse
set hls | let @/ = 'a'
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.high cterm=bold gui=bold
hi @tshl.name cterm=italic gui=italic
hi @tshl.bin cterm=underline gui=underline
hi @tshl.call ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 9, 'hl_group': 'Search', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 17, 'hl_group': 'Todo', 'priority': 85})
hi H1 guibg=Blue
hi H2 cterm=underline gui=underline
hi CurSearch cterm=underline gui=underline
hi M1 ctermbg=4 guibg=Blue
call matchadd('M1', '1', 10)
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.cap cterm=reverse gui=reverse
hi @tshl.left ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 17, 'hl_group': 'H1', 'priority': 130})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 16, 'hl_group': 'H1', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 12, 'hl_group': 'H2', 'priority': 95})
hi H1 cterm=underline gui=underline
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'l'
hi M1 cterm=underline gui=underline
call matchadd('M1', 'o', 0)
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'print(''a'', 42, y)', 'local x = "hello world" -- a comment'])
hi @tshl.high cterm=underline gui=underline
hi @tshl.bin cterm=italic gui=italic
hi @tshl.name guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 14, 'hl_group': 'Search', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 1, {'end_col': 11, 'hl_group': 'Search'})
hi H1 cterm=underline gui=underline
hi H2 cterm=reverse gui=reverse
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 cterm=reverse gui=reverse
match M1 /1/
hi M2 guibg=Blue
2match M2 /\<x\>/
call cursor(2, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'x = x + 1', 'if x == 10 then y = ''z'' end', 'for i = 1, 100 do print(i) end', '-- only a comment'])
hi @tshl.low cterm=underline gui=underline
hi @tshl.call cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 0, {'end_col': 10, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 7, {'end_col': 8, 'hl_group': 'Search', 'priority': 95})
hi H1 ctermfg=1 guifg=Red
hi H2 guibg=Blue
set hls | let @/ = 'a'
hi M1 ctermfg=1 guifg=Red
call matchadd('M1', 'n', 10)
hi M2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
2match M2 /\<x\>/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'x = x + 1', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end'])
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.call ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 9, 'hl_group': 'Search', 'priority': 110})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=underline gui=underline
hi CurSearch cterm=underline gui=underline
set hls | let @/ = 'a'
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end', 'for i = 1, 100 do print(i) end', 'x = x + 1'])
hi @tshl.name cterm=italic gui=italic
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.call ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 16, 'hl_group': 'H1', 'priority': 79})
hi H1 cterm=reverse gui=reverse
hi H2 ctermbg=4 guibg=Blue
set hls | let @/ = 'end'
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }'])
hi @tshl.left cterm=underline gui=underline
hi @tshl.cap cterm=underline gui=underline
hi @tshl.name ctermfg=1 guifg=Red
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 4, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 19, 'hl_group': 'H2', 'priority': 90})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 5, 'hl_group': 'H1', 'priority': 95})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=underline gui=underline
hi CurSearch ctermbg=4 guibg=Blue
set hls | let @/ = 'l'
hi M1 ctermfg=1 guifg=Red
match M1 /l/
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local f = function(a, b) return a .. "-" .. b end', 'print(''a'', 42, y)', 'for i = 1, 100 do print(i) end', '-- only a comment'])
hi @tshl.call cterm=reverse gui=reverse
hi @tshl.cap ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 1, {'end_col': 4, 'hl_group': 'Todo', 'priority': 79})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 cterm=underline gui=underline
hi M1 ctermfg=1 guifg=Red
match M1 /l/
call cursor(3, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', 'x = x + 1'])
hi @tshl.high ctermbg=4 guibg=Blue
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 9, 'hl_group': 'H2', 'priority': 130})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 10, 'hl_group': 'Search'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 8, 'hl_group': 'H2', 'priority': 121})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /--.*/
hi M2 cterm=underline gui=underline
2match M2 /n/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['-- only a comment', 'for i = 1, 100 do print(i) end'])
hi @tshl.low ctermfg=1 guifg=Red
hi @tshl.bin cterm=underline gui=underline
hi @tshl.name cterm=underline gui=underline
hi @tshl.cap guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 16, 'hl_group': 'H1', 'priority': 130})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 14, 'hl_group': 'Search', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 11, 'hl_group': 'H1', 'priority': 79})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search ctermfg=1 guifg=Red
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'a'
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'for i = 1, 100 do print(i) end', 'print(''a'', 42, y)'])
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.name ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 16, 'hl_group': 'H2', 'priority': 121})
hi H1 guibg=Blue
hi H2 ctermfg=1 guifg=Red
set hls | let @/ = 'local'
hi M2 ctermfg=1 guifg=Red
2match M2 /n/
call cursor(3, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment', 'return { name = "n", n = 3 }'])
hi @tshl.cap cterm=italic gui=italic
hi @tshl.left ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 4, 'hl_group': 'H1', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 1, 'hl_group': 'H2', 'priority': 100})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 cterm=underline gui=underline
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 cterm=reverse gui=reverse
call matchadd('M1', 'a', 20)
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /local/
call cursor(2, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'local f = function(a, b) return a .. "-" .. b end', 'return { name = "n", n = 3 }', 'local x = "hello world" -- a comment', 'for i = 1, 100 do print(i) end'])
hi @tshl.bin cterm=underline gui=underline
hi @tshl.left ctermbg=4 guibg=Blue
hi @tshl.low cterm=italic gui=italic
hi @tshl.name ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 6, 'hl_group': 'H2', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 15, 'hl_group': 'Search', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 14, 'hl_group': 'Search', 'priority': 10})
hi H1 cterm=reverse gui=reverse
hi H2 guibg=Blue
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'end'
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /local/
call cursor(4, 1)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set cul
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['if x == 10 then y = ''z'' end', '-- only a comment'])
hi @tshl.left ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.cap cterm=reverse gui=reverse
hi @tshl.call cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 13, 'hl_group': 'H1', 'priority': 79})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 10, 'hl_group': 'Todo', 'priority': 80})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=reverse gui=reverse
hi clear Search | hi Search ctermfg=1 guifg=Red
set hls | let @/ = 'o'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
match M1 /\<x\>/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'x = x + 1', 'return { name = "n", n = 3 }'])
hi @tshl.left cterm=italic gui=italic
hi @tshl.bin cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 8, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 2, {'end_col': 7, 'hl_group': 'Search', 'priority': 90})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi clear Search | hi Search cterm=underline gui=underline
hi CurSearch ctermfg=1 guifg=Red
call cursor(3, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['for i = 1, 100 do print(i) end', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }'])
hi @tshl.high cterm=italic gui=italic
hi @tshl.cap guibg=Blue
hi @tshl.left cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 3, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 3, {'end_col': 15, 'hl_group': 'H1', 'priority': 101})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 4, {'end_col': 6, 'hl_group': 'Todo', 'priority': 101})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi clear Search | hi Search ctermbg=4 guibg=Blue cterm=bold gui=bold
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', 'print(''a'', 42, y)'])
hi @tshl.left ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.call ctermbg=4 guibg=Blue
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 5, 'hl_group': 'Search', 'priority': 130})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=reverse gui=reverse
hi clear Search | hi Search ctermbg=4 guibg=Blue
hi CurSearch ctermfg=1 ctermbg=2 guifg=Red guibg=Green
set hls | let @/ = 'l'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', 'a', -1)
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['-- only a comment', 'if x == 10 then y = ''z'' end', 'return { name = "n", n = 3 }', 'for i = 1, 100 do print(i) end', 'x = x + 1'])
hi @tshl.name cterm=bold gui=bold
hi @tshl.bin cterm=bold gui=bold
hi @tshl.left cterm=bold gui=bold
hi @tshl.call cterm=underline gui=underline
hi @tshl.cap ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 17, 'hl_group': 'H2', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 0, {'end_col': 9, 'hl_group': 'Search', 'priority': 80})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=underline gui=underline
set hls | let @/ = 'l'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /n/
call cursor(2, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.cap cterm=bold gui=bold
hi @tshl.bin cterm=bold gui=bold
hi @tshl.high cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 15, 'hl_group': 'Todo', 'priority': 80})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 6, 'hl_group': 'H2', 'priority': 121})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 9, 'hl_group': 'H2', 'priority': 121})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'local'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /\<x\>/
hi M2 cterm=reverse gui=reverse
2match M2 /--.*/
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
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
hi @tshl.left guibg=Blue
hi @tshl.name ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.call ctermbg=4 guibg=Blue
hi @tshl.bin cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 9, 'hl_group': 'Todo', 'priority': 100})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=reverse gui=reverse
set hls | let @/ = 'o'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '--.*', 10)
call cursor(1, 20)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['for i = 1, 100 do print(i) end', 'print(''a'', 42, y)'])
hi @tshl.cap cterm=reverse gui=reverse
hi @tshl.name cterm=reverse gui=reverse
hi @tshl.high guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 6, 'hl_group': 'H1', 'priority': 79})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 13, 'hl_group': 'Todo', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 16, 'hl_group': 'Search', 'priority': 101})
hi H1 cterm=reverse gui=reverse
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'end'
call cursor(2, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print(''a'', 42, y)', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.left cterm=bold gui=bold
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.low ctermbg=4 guibg=Blue
hi @tshl.call cterm=bold gui=bold
hi @tshl.name cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 5, {'end_col': 16, 'hl_group': 'Todo', 'priority': 80})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 13, 'hl_group': 'Search', 'priority': 121})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = 'end'
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
hi @tshl.bin cterm=underline gui=underline
hi @tshl.call ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.left guibg=Blue
hi @tshl.high cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 16, 'hl_group': 'Search', 'priority': 80})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 17, 'hl_group': 'Todo', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 16, 'hl_group': 'H1', 'priority': 101})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 guibg=Blue
set hls | let @/ = 'local'
hi M1 cterm=reverse gui=reverse
call matchadd('M1', '\<x\>', 10)
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['print(''a'', 42, y)', 'local x = "hello world" -- a comment', '-- only a comment', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.bin ctermbg=4 guibg=Blue
hi @tshl.cap guibg=Blue
hi @tshl.left cterm=bold gui=bold
hi @tshl.name ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 1, {'end_col': 12, 'hl_group': 'H1', 'priority': 80})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 4, {'end_col': 8, 'hl_group': 'Search', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 8, {'end_col': 17, 'hl_group': 'H1', 'priority': 80})
hi H1 cterm=underline gui=underline
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch guibg=Blue
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '\<x\>', 20)
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = x + 1', 'return { name = "n", n = 3 }', 'local f = function(a, b) return a .. "-" .. b end', '-- only a comment'])
hi @tshl.bin cterm=italic gui=italic
hi @tshl.left ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 1, {'end_col': 10, 'hl_group': 'H1'})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 cterm=underline gui=underline
hi clear Search | hi Search guibg=Blue
set hls | let @/ = 'o'
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['return { name = "n", n = 3 }', 'print(''a'', 42, y)', 'if x == 10 then y = ''z'' end', 'x = x + 1', 'for i = 1, 100 do print(i) end'])
hi @tshl.low guibg=Blue
hi @tshl.high ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 12, 'hl_group': 'H1', 'priority': 130})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 2, {'end_col': 3, 'hl_group': 'H1', 'priority': 110})
hi H1 ctermfg=1 guifg=Red
hi H2 guibg=Blue
hi clear Search | hi Search ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
set hls | let @/ = '\<x\>'
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
match M1 /\<x\>/
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local x = "hello world" -- a comment', 'x = x + 1', '-- only a comment'])
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.name ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 9, 'hl_group': 'H1', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 7, {'end_col': 11, 'hl_group': 'H1', 'priority': 79})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 6, 'hl_group': 'Search', 'priority': 120})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi CurSearch ctermbg=4 guibg=Blue cterm=bold gui=bold
hi M1 ctermbg=4 guibg=Blue cterm=bold gui=bold
call matchadd('M1', '["'']', 20)
hi M2 cterm=underline gui=underline
2match M2 /--.*/
call cursor(1, 12)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['if x == 10 then y = ''z'' end', '-- only a comment'])
hi @tshl.name ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.cap ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 19, 'hl_group': 'H1', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 8, 'hl_group': 'Search', 'priority': 79})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 6, 'hl_group': 'Todo', 'priority': 130})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 cterm=reverse gui=reverse
hi clear Search | hi Search cterm=underline gui=underline
set hls | let @/ = '["'']'
hi M1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
call matchadd('M1', '1', -1)
call cursor(1, 2)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['x = x + 1'])
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.left cterm=reverse gui=reverse
hi @tshl.cap ctermfg=1 guifg=Red
hi @tshl.bin cterm=bold gui=bold
hi @tshl.high cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 9, 'hl_group': 'Search'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=reverse gui=reverse
hi CurSearch ctermfg=1 guifg=Red
set hls | let @/ = 'a'
call cursor(1, 5)
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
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
call setline(1, ['return { name = "n", n = 3 }', 'if x == 10 then y = ''z'' end', 'print(''a'', 42, y)', 'x = x + 1', 'local f = function(a, b) return a .. "-" .. b end'])
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.name cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 4, {'end_col': 7, 'hl_group': 'H2', 'priority': 80})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 guibg=Blue
set hls | let @/ = 'l'
hi M2 ctermbg=4 guibg=Blue cterm=bold gui=bold
2match M2 /n/
call cursor(2, 20)
redraw!
let g:d = Win()
echo g:d
