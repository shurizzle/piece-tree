set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'x = ''n + 10'' .. y'])
hi @tshl.bin ctermfg=2 guifg=Green
hi @number cterm=underline gui=underline
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @string ctermbg=4 guibg=Blue
hi @variable cterm=underline gui=underline
hi @tshl.str ctermfg=2 guifg=Green
hi @tshl.low cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 10, {'end_col': 17, 'hl_group': 'H2', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 6, 'hl_group': 'H1', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 3, 'hl_group': 'H2'})
hi H1 ctermfg=2 guifg=Green
hi H2 cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y'])
hi @tshl.bin cterm=bold gui=bold
hi @tshl.low ctermfg=2 guifg=Green
hi @string cterm=reverse gui=reverse
hi @variable ctermbg=4 guibg=Blue
hi @number ctermbg=4 guibg=Blue
hi @tshl.str cterm=italic gui=italic
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'local t = { "if a then b = 2 end", 3 }'])
hi @variable ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.str ctermfg=2 guifg=Green
hi @tshl.bin ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"'])
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @variable cterm=italic gui=italic
hi @tshl.bin ctermfg=2 guifg=Green
hi @tshl.str cterm=underline gui=underline
hi @tshl.high cterm=bold gui=bold
hi @number ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'y = 42', 'print("local v = w")'])
hi @variable cterm=bold gui=bold
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.low ctermfg=2 guifg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 6, 'hl_group': 'H1', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 5, {'end_col': 16, 'hl_group': 'H2', 'priority': 105})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'local s = "x = 1 + y"', 'y = 42'])
hi @variable cterm=bold gui=bold
hi @number ctermfg=2 guifg=Green
hi @tshl.bin cterm=italic gui=italic
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.str ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 4, {'end_col': 6, 'hl_group': 'H1', 'priority': 125})
hi H1 ctermfg=2 guifg=Green
hi H2 ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'print("local v = w")', 'f(''return z'')', 'local t = { "if a then b = 2 end", 3 }'])
hi @variable ctermfg=1 guifg=Red
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @number ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @string cterm=reverse gui=reverse
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 9, {'end_col': 19, 'hl_group': 'H1', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 1, {'end_col': 10, 'hl_group': 'H2', 'priority': 110})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y'])
hi @number cterm=underline gui=underline
hi @tshl.bin ctermfg=2 guifg=Green
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.str cterm=underline gui=underline
hi @keyword cterm=bold gui=bold
hi @string ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 6, 'hl_group': 'H1', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 7, 'hl_group': 'H1', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 10, {'end_col': 17, 'hl_group': 'H2', 'priority': 105})
hi H1 ctermfg=2 guifg=Green
hi H2 ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }', 'y = 42', 'local s = "x = 1 + y"'])
hi @number cterm=underline gui=underline
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @variable cterm=italic gui=italic
hi @keyword ctermfg=1 guifg=Red
hi @tshl.high cterm=underline gui=underline
hi @tshl.bin cterm=italic gui=italic
hi @tshl.str cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 6, 'hl_group': 'H2', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 12, 'hl_group': 'H2', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 9, {'end_col': 10, 'hl_group': 'H1', 'priority': 120})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'local t = { "if a then b = 2 end", 3 }', 'y = 42', 'x = ''n + 10'' .. y'])
hi @tshl.bin cterm=reverse gui=reverse
hi @number ctermbg=4 guibg=Blue
hi @string ctermbg=4 guibg=Blue
hi @variable ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"'])
hi @tshl.low cterm=bold gui=bold
hi @tshl.high cterm=italic gui=italic
hi @number cterm=bold gui=bold
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'local t = { "if a then b = 2 end", 3 }', 'x = ''n + 10'' .. y', 'f(''return z'')'])
hi @tshl.str cterm=italic gui=italic
hi @number ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @variable cterm=reverse gui=reverse
hi @string ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 1, {'end_col': 13, 'hl_group': 'H1', 'priority': 125})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'f(''return z'')', 'x = ''n + 10'' .. y', 'print("local v = w")'])
hi @string cterm=reverse gui=reverse
hi @keyword ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 9, {'end_col': 16, 'hl_group': 'H2', 'priority': 90})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 3, 'hl_group': 'H1', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 4, {'end_col': 15, 'hl_group': 'H1', 'priority': 100})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')'])
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.bin cterm=underline gui=underline
hi @tshl.high ctermfg=2 guifg=Green
hi @variable ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @keyword cterm=underline gui=underline
hi @tshl.str cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 10, {'end_col': 11, 'hl_group': 'H2', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 13, 'hl_group': 'H2'})
hi H1 cterm=reverse gui=reverse
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")'])
hi @variable cterm=reverse gui=reverse
hi @tshl.str ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @number cterm=underline gui=underline
hi @tshl.bin ctermfg=2 guifg=Green
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'local t = { "if a then b = 2 end", 3 }', 'print("local v = w")', 'x = ''n + 10'' .. y'])
hi @tshl.str ctermbg=4 guibg=Blue
hi @string ctermbg=4 guibg=Blue
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermfg=2 guifg=Green
hi @number ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @variable ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @keyword ctermfg=1 guifg=Red
hi @tshl.high cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')'])
hi @tshl.str ctermfg=2 guifg=Green
hi @variable ctermfg=1 guifg=Red
hi @keyword cterm=italic gui=italic
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin cterm=bold gui=bold
hi @string cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")'])
hi @string cterm=bold gui=bold
hi @tshl.high ctermfg=2 guifg=Green
hi @number cterm=underline gui=underline
hi @tshl.str ctermbg=4 guibg=Blue
hi @variable cterm=bold gui=bold
hi @tshl.bin cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'print("local v = w")'])
hi @string ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high cterm=bold gui=bold
hi @number cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }'])
hi @keyword ctermbg=4 guibg=Blue
hi @number ctermfg=2 guifg=Green
hi @tshl.bin ctermfg=2 guifg=Green
hi @variable ctermbg=4 guibg=Blue
hi @tshl.high cterm=underline gui=underline
hi @string ctermbg=4 guibg=Blue
hi @tshl.str cterm=italic gui=italic
hi @tshl.low cterm=italic gui=italic
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42', 'x = ''n + 10'' .. y'])
hi @tshl.high cterm=italic gui=italic
hi @tshl.bin cterm=reverse gui=reverse
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @keyword cterm=bold gui=bold
hi @variable cterm=bold gui=bold
hi @string cterm=reverse gui=reverse
hi @tshl.str cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 6, 'hl_group': 'H1', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 5, 'hl_group': 'H2', 'priority': 125})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"'])
hi @keyword cterm=reverse gui=reverse
hi @variable ctermfg=1 guifg=Red
hi @tshl.str cterm=italic gui=italic
hi @tshl.bin ctermfg=2 guifg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 15, 'hl_group': 'H1', 'priority': 105})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'print("local v = w")', 'local t = { "if a then b = 2 end", 3 }', 'local s = "x = 1 + y"'])
hi @tshl.high cterm=reverse gui=reverse
hi @keyword cterm=bold gui=bold
hi @tshl.low ctermfg=2 guifg=Green
hi @tshl.bin ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 9, {'end_col': 17, 'hl_group': 'H2', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 9, {'end_col': 20, 'hl_group': 'H1', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 9, {'end_col': 18, 'hl_group': 'H2', 'priority': 115})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'y = 42', 'local t = { "if a then b = 2 end", 3 }'])
hi @tshl.high cterm=bold gui=bold
hi @number ctermbg=4 guibg=Blue
hi @tshl.str cterm=reverse gui=reverse
hi @tshl.low cterm=bold gui=bold
hi @tshl.bin ctermfg=2 guifg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 9, 'hl_group': 'H1', 'priority': 115})
hi H1 ctermfg=2 guifg=Green
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"'])
hi @tshl.str ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high cterm=reverse gui=reverse
hi @keyword cterm=underline gui=underline
hi @number ctermbg=4 guibg=Blue
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermfg=2 guifg=Green
hi @variable cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 9, {'end_col': 17, 'hl_group': 'H1', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 8, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 8, 'hl_group': 'H1', 'priority': 85})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'local t = { "if a then b = 2 end", 3 }', 'x = ''n + 10'' .. y'])
hi @tshl.high cterm=bold gui=bold
hi @tshl.bin cterm=underline gui=underline
hi @number cterm=reverse gui=reverse
hi @keyword ctermbg=4 guibg=Blue
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.str cterm=underline gui=underline
hi @string cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'x = ''n + 10'' .. y', 'y = 42', 'local s = "x = 1 + y"'])
hi @number ctermfg=1 guifg=Red
hi @tshl.str ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermfg=1 guifg=Red
hi @keyword cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 11, 'hl_group': 'H2', 'priority': 105})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 10, {'end_col': 17, 'hl_group': 'H2'})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'x = ''n + 10'' .. y'])
hi @tshl.str ctermbg=4 guibg=Blue
hi @number ctermfg=1 guifg=Red
hi @string ctermfg=2 guifg=Green
hi @tshl.bin ctermfg=2 guifg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 13, 'hl_group': 'H1', 'priority': 125})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 19, 'hl_group': 'H1', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 9, 'hl_group': 'H2', 'priority': 85})
hi H1 cterm=reverse gui=reverse
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")'])
hi @keyword cterm=bold gui=bold
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.low ctermfg=2 guifg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 16, 'hl_group': 'H1', 'priority': 115})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 10, 'hl_group': 'H1'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'f(''return z'')'])
hi @tshl.low ctermbg=4 guibg=Blue
hi @number ctermfg=1 guifg=Red
hi @tshl.high ctermfg=2 guifg=Green
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 5, 'hl_group': 'H2', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 9, 'hl_group': 'H2', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 7, 'hl_group': 'H2'})
hi H1 cterm=reverse gui=reverse
hi H2 ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'y = 42'])
hi @number ctermbg=4 guibg=Blue
hi @tshl.low ctermbg=4 guibg=Blue
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @keyword ctermfg=1 guifg=Red
hi @tshl.bin cterm=bold gui=bold
hi @string ctermfg=1 guifg=Red
hi @variable cterm=underline gui=underline
hi @tshl.str ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 10, {'end_col': 13, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 13, 'hl_group': 'H2', 'priority': 90})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42', 'x = ''n + 10'' .. y', 'local t = { "if a then b = 2 end", 3 }', 'f(''return z'')'])
hi @number ctermfg=1 guifg=Red
hi @variable ctermbg=4 guibg=Blue
hi @tshl.high ctermfg=2 guifg=Green
hi @tshl.str cterm=reverse gui=reverse
hi @tshl.low cterm=underline gui=underline
hi @tshl.bin ctermfg=1 guifg=Red
hi @keyword ctermfg=2 guifg=Green
hi @string cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 2, {'end_col': 4, 'hl_group': 'H1', 'priority': 115})
hi H1 cterm=underline gui=underline
hi H2 ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'y = 42'])
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.str ctermbg=4 guibg=Blue
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @number cterm=reverse gui=reverse
hi @tshl.bin cterm=italic gui=italic
hi @variable ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 6, 'hl_group': 'H2', 'priority': 90})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 6, 'hl_group': 'H1', 'priority': 105})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')'])
hi @keyword ctermfg=2 guifg=Green
hi @string cterm=bold gui=bold
hi @tshl.str ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin cterm=reverse gui=reverse
hi @tshl.low cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 7, 'hl_group': 'H2', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 6, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42', 'f(''return z'')', 'print("local v = w")', 'local t = { "if a then b = 2 end", 3 }'])
hi @tshl.str ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @string cterm=reverse gui=reverse
hi @number ctermfg=2 guifg=Green
hi @keyword cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 8, {'end_col': 20, 'hl_group': 'H2', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 1, {'end_col': 8, 'hl_group': 'H2', 'priority': 120})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'local s = "x = 1 + y"'])
hi @tshl.bin cterm=bold gui=bold
hi @number ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @variable cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 3, 'hl_group': 'H2'})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y'])
hi @tshl.str ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=bold gui=bold
hi @keyword ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 10, {'end_col': 17, 'hl_group': 'H2', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 5, 'hl_group': 'H2', 'priority': 100})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'local t = { "if a then b = 2 end", 3 }', 'y = 42', 'f(''return z'')'])
hi @tshl.bin ctermfg=1 guifg=Red
hi @string cterm=underline gui=underline
hi @keyword cterm=reverse gui=reverse
hi @tshl.low cterm=bold gui=bold
hi @tshl.str cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 4, {'end_col': 6, 'hl_group': 'H1', 'priority': 95})
hi H1 ctermfg=2 guifg=Green
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'print("local v = w")', 'y = 42', 'f(''return z'')'])
hi @number ctermfg=1 guifg=Red
hi @tshl.high cterm=reverse gui=reverse
hi @keyword cterm=bold gui=bold
hi @string cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')'])
hi @variable ctermbg=4 guibg=Blue
hi @number cterm=italic gui=italic
hi @tshl.high cterm=bold gui=bold
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.str ctermfg=1 guifg=Red
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")'])
hi @tshl.str ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @string cterm=reverse gui=reverse
hi @variable ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 3, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 12, 'hl_group': 'H2', 'priority': 105})
hi H1 cterm=underline gui=underline
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42', 'print("local v = w")'])
hi @number cterm=underline gui=underline
hi @string ctermfg=2 guifg=Green
hi @tshl.high cterm=italic gui=italic
hi @variable cterm=underline gui=underline
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'local s = "x = 1 + y"', 'f(''return z'')'])
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @keyword cterm=bold gui=bold
hi @string ctermfg=2 guifg=Green
hi @tshl.high cterm=bold gui=bold
hi @tshl.str cterm=bold gui=bold
hi @number cterm=reverse gui=reverse
hi @tshl.bin cterm=underline gui=underline
hi @variable ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y'])
hi @tshl.low ctermfg=2 guifg=Green
hi @tshl.str ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @number cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 17, 'hl_group': 'H2', 'priority': 125})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 2, 'hl_group': 'H2', 'priority': 90})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 11, 'hl_group': 'H2', 'priority': 120})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42', 'f(''return z'')', 'local t = { "if a then b = 2 end", 3 }'])
hi @tshl.str ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin cterm=underline gui=underline
hi @tshl.low cterm=bold gui=bold
hi @number ctermfg=1 guifg=Red
hi @keyword cterm=bold gui=bold
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'y = 42', 'x = ''n + 10'' .. y'])
hi @tshl.low ctermbg=4 guibg=Blue
hi @variable ctermfg=2 guifg=Green
hi @tshl.str ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 7, 'hl_group': 'H2', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 9, {'end_col': 19, 'hl_group': 'H1', 'priority': 105})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 6, 'hl_group': 'H2', 'priority': 100})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42'])
hi @keyword ctermfg=1 guifg=Red
hi @tshl.str ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @string cterm=underline gui=underline
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @variable ctermfg=1 guifg=Red
hi @tshl.low ctermfg=2 guifg=Green
hi @number ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 6, 'hl_group': 'H2', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 6, 'hl_group': 'H2', 'priority': 95})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42', 'local s = "x = 1 + y"'])
hi @tshl.low cterm=bold gui=bold
hi @number ctermfg=2 guifg=Green
hi @string cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 6, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"'])
hi @string ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @number ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin cterm=italic gui=italic
hi @keyword ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=underline gui=underline
hi @tshl.str cterm=italic gui=italic
hi @variable ctermfg=2 guifg=Green
hi @tshl.high cterm=italic gui=italic
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'local s = "x = 1 + y"', 'x = ''n + 10'' .. y', 'y = 42'])
hi @string ctermfg=2 guifg=Green
hi @tshl.str ctermfg=2 guifg=Green
hi @tshl.high ctermfg=1 guifg=Red
hi @number ctermbg=4 guibg=Blue
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @keyword ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'y = 42', 'local t = { "if a then b = 2 end", 3 }'])
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.high cterm=italic gui=italic
hi @variable cterm=reverse gui=reverse
hi @number ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 6, 'hl_group': 'H2', 'priority': 90})
hi H1 cterm=underline gui=underline
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'y = 42', 'local t = { "if a then b = 2 end", 3 }'])
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.low ctermfg=1 guifg=Red
hi @variable ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @string cterm=bold gui=bold
hi @tshl.high cterm=reverse gui=reverse
hi @number ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'local t = { "if a then b = 2 end", 3 }', 'print("local v = w")', 'y = 42'])
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @number ctermbg=4 guibg=Blue
hi @keyword cterm=bold gui=bold
hi @variable ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin cterm=underline gui=underline
hi @tshl.str cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'local t = { "if a then b = 2 end", 3 }', 'local s = "x = 1 + y"', 'y = 42'])
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin cterm=underline gui=underline
hi @variable cterm=bold gui=bold
hi @tshl.high cterm=reverse gui=reverse
hi @keyword cterm=italic gui=italic
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @number cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'y = 42'])
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.str ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high cterm=bold gui=bold
hi @keyword cterm=italic gui=italic
hi @variable cterm=reverse gui=reverse
hi @number cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 6, 'hl_group': 'H2', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 6, 'hl_group': 'H1', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 6, 'hl_group': 'H1', 'priority': 90})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'x = ''n + 10'' .. y'])
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.str ctermbg=4 guibg=Blue
hi @number cterm=underline gui=underline
hi @tshl.high ctermbg=4 guibg=Blue
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 6, 'hl_group': 'H2', 'priority': 105})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 9, 'hl_group': 'H2', 'priority': 105})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'local t = { "if a then b = 2 end", 3 }', 'print("local v = w")', 'f(''return z'')'])
hi @number cterm=italic gui=italic
hi @tshl.str cterm=reverse gui=reverse
hi @keyword cterm=italic gui=italic
hi @tshl.high cterm=bold gui=bold
hi @variable cterm=bold gui=bold
hi @tshl.bin cterm=underline gui=underline
hi @string cterm=italic gui=italic
hi @tshl.low cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 1, {'end_col': 12, 'hl_group': 'H2', 'priority': 105})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 18, 'hl_group': 'H1', 'priority': 120})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'local s = "x = 1 + y"', 'print("local v = w")', 'y = 42'])
hi @tshl.bin ctermfg=2 guifg=Green
hi @string ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @keyword ctermfg=1 guifg=Red
hi @tshl.high cterm=italic gui=italic
hi @variable ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'print("local v = w")', 'local t = { "if a then b = 2 end", 3 }', 'x = ''n + 10'' .. y'])
hi @variable ctermfg=1 guifg=Red
hi @tshl.bin cterm=italic gui=italic
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low cterm=bold gui=bold
hi @number ctermfg=1 guifg=Red
hi @tshl.high ctermfg=2 guifg=Green
hi @string cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 9, {'end_col': 13, 'hl_group': 'H1', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 7, {'end_col': 17, 'hl_group': 'H1', 'priority': 90})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 8, 'hl_group': 'H2', 'priority': 110})
hi H1 cterm=reverse gui=reverse
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'local s = "x = 1 + y"'])
hi @tshl.str cterm=bold gui=bold
hi @number cterm=bold gui=bold
hi @tshl.bin cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'x = ''n + 10'' .. y', 'print("local v = w")', 'local t = { "if a then b = 2 end", 3 }'])
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermfg=2 guifg=Green
hi @number cterm=italic gui=italic
hi @string cterm=bold gui=bold
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low ctermbg=4 guibg=Blue
hi @tshl.str cterm=reverse gui=reverse
hi @variable cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42', 'local s = "x = 1 + y"', 'x = ''n + 10'' .. y', 'local t = { "if a then b = 2 end", 3 }'])
hi @string ctermfg=1 guifg=Red
hi @variable cterm=underline gui=underline
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 8, 'hl_group': 'H1', 'priority': 105})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 2, {'end_col': 13, 'hl_group': 'H1', 'priority': 115})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 4, {'end_col': 10, 'hl_group': 'H1', 'priority': 100})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }', 'local s = "x = 1 + y"'])
hi @keyword ctermfg=1 guifg=Red
hi @string cterm=reverse gui=reverse
hi @tshl.str cterm=italic gui=italic
hi @variable ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin cterm=reverse gui=reverse
hi @tshl.low ctermbg=4 guibg=Blue
hi @tshl.high cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 13, 'hl_group': 'H2', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 11, 'hl_group': 'H1', 'priority': 120})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42'])
hi @tshl.bin cterm=reverse gui=reverse
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @string ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.str cterm=underline gui=underline
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')'])
hi @number cterm=underline gui=underline
hi @keyword ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 10, {'end_col': 11, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 9, 'hl_group': 'H1', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 6, 'hl_group': 'H1', 'priority': 110})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'local s = "x = 1 + y"', 'local t = { "if a then b = 2 end", 3 }'])
hi @number cterm=italic gui=italic
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.str cterm=italic gui=italic
hi @keyword ctermfg=1 ctermbg=2 guifg=Red guibg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'print("local v = w")', 'local t = { "if a then b = 2 end", 3 }'])
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=bold gui=bold
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 9, {'end_col': 18, 'hl_group': 'H2', 'priority': 120})
hi H1 ctermbg=4 guibg=Blue
hi H2 cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'f(''return z'')', 'x = ''n + 10'' .. y'])
hi @variable cterm=underline gui=underline
hi @number cterm=underline gui=underline
hi @tshl.str ctermfg=2 guifg=Green
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermfg=2 guifg=Green
hi @string cterm=bold gui=bold
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')'])
hi @variable cterm=italic gui=italic
hi @keyword cterm=bold gui=bold
hi @tshl.str cterm=reverse gui=reverse
hi @number ctermfg=1 guifg=Red
hi @tshl.high ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'f(''return z'')', 'x = ''n + 10'' .. y', 'y = 42'])
hi @tshl.str ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @variable ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @string cterm=bold gui=bold
hi @tshl.high ctermbg=4 guibg=Blue
hi @tshl.bin ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }', 'print("local v = w")', 'x = ''n + 10'' .. y', 'f(''return z'')'])
hi @tshl.str cterm=reverse gui=reverse
hi @tshl.bin cterm=reverse gui=reverse
hi @number cterm=reverse gui=reverse
hi @tshl.high cterm=italic gui=italic
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 2, {'end_col': 3, 'hl_group': 'H2', 'priority': 85})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'y = 42', 'f(''return z'')'])
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @string ctermfg=1 guifg=Red
hi @tshl.low cterm=italic gui=italic
hi @tshl.str ctermfg=2 guifg=Green
hi @keyword ctermfg=2 guifg=Green
hi @number cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 6, 'hl_group': 'H1', 'priority': 95})
hi H1 cterm=underline gui=underline
hi H2 ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'y = 42'])
hi @variable ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @keyword cterm=italic gui=italic
hi @tshl.bin cterm=reverse gui=reverse
hi @string ctermfg=1 guifg=Red
hi @tshl.low ctermfg=1 guifg=Red
hi @number ctermbg=4 guibg=Blue
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.str ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'f(''return z'')'])
hi @tshl.str cterm=bold gui=bold
hi @variable ctermfg=2 guifg=Green
hi @tshl.low ctermfg=2 guifg=Green
hi @number cterm=italic gui=italic
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high cterm=italic gui=italic
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42'])
hi @tshl.bin ctermbg=4 guibg=Blue
hi @tshl.high ctermfg=2 guifg=Green
hi @tshl.str cterm=reverse gui=reverse
hi @keyword cterm=bold gui=bold
hi @variable ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 6, 'hl_group': 'H1', 'priority': 115})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 6, 'hl_group': 'H1', 'priority': 105})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }', 'x = ''n + 10'' .. y', 'print("local v = w")'])
hi @tshl.low ctermbg=4 guibg=Blue
hi @number ctermfg=2 guifg=Green
hi @tshl.bin ctermfg=1 guifg=Red
hi @variable cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 3, 'hl_group': 'H1', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 2, {'end_col': 3, 'hl_group': 'H2', 'priority': 90})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 10, {'end_col': 20, 'hl_group': 'H1', 'priority': 115})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'x = ''n + 10'' .. y', 'local s = "x = 1 + y"', 'f(''return z'')'])
hi @tshl.str ctermbg=4 guibg=Blue
hi @variable ctermbg=4 guibg=Blue
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.high cterm=italic gui=italic
hi @number ctermbg=4 guibg=Blue
hi @keyword ctermfg=1 guifg=Red
hi @tshl.low ctermfg=1 guifg=Red
hi @string cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 14, 'hl_group': 'H2', 'priority': 125})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }', 'local s = "x = 1 + y"', 'x = ''n + 10'' .. y', 'y = 42'])
hi @tshl.str ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermfg=1 guifg=Red
hi @string ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @variable cterm=bold gui=bold
hi @number ctermfg=1 guifg=Red
hi @keyword cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 10, {'end_col': 18, 'hl_group': 'H2', 'priority': 110})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42', 'print("local v = w")'])
hi @tshl.bin ctermfg=1 guifg=Red
hi @string ctermfg=1 guifg=Red
hi @variable cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 3, {'end_col': 11, 'hl_group': 'H2', 'priority': 100})
hi H1 cterm=reverse gui=reverse
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }', 'y = 42', 'x = ''n + 10'' .. y', 'f(''return z'')'])
hi @tshl.str ctermfg=2 guifg=Green
hi @number cterm=reverse gui=reverse
hi @tshl.low cterm=bold gui=bold
hi @variable ctermbg=4 guibg=Blue
hi @keyword cterm=italic gui=italic
hi @tshl.bin cterm=underline gui=underline
hi @string ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 6, 'hl_group': 'H1', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 8, {'end_col': 17, 'hl_group': 'H2', 'priority': 110})
hi H1 cterm=underline gui=underline
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"'])
hi @variable cterm=underline gui=underline
hi @number cterm=underline gui=underline
hi @tshl.high cterm=italic gui=italic
hi @keyword cterm=italic gui=italic
hi @tshl.str cterm=italic gui=italic
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @string ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 11, 'hl_group': 'H1', 'priority': 105})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 7, 'hl_group': 'H2', 'priority': 120})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'print("local v = w")', 'local t = { "if a then b = 2 end", 3 }'])
hi @keyword cterm=bold gui=bold
hi @variable ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high cterm=reverse gui=reverse
hi @string ctermbg=4 guibg=Blue
hi @number ctermfg=2 guifg=Green
hi @tshl.str cterm=underline gui=underline
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 6, {'end_col': 13, 'hl_group': 'H2', 'priority': 115})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'f(''return z'')', 'x = ''n + 10'' .. y', 'print("local v = w")'])
hi @variable cterm=italic gui=italic
hi @string cterm=underline gui=underline
hi @tshl.high cterm=bold gui=bold
hi @number ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @keyword cterm=italic gui=italic
hi @tshl.low cterm=underline gui=underline
hi @tshl.str ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermfg=2 guifg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 5, {'end_col': 11, 'hl_group': 'H2', 'priority': 105})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 13, 'hl_group': 'H1', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 8, 'hl_group': 'H2', 'priority': 110})
hi H1 cterm=reverse gui=reverse
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'y = 42', 'x = ''n + 10'' .. y', 'local t = { "if a then b = 2 end", 3 }'])
hi @number ctermfg=1 guifg=Red
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low ctermfg=2 guifg=Green
hi @tshl.str ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin cterm=bold gui=bold
hi @variable ctermfg=1 guifg=Red
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @keyword cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'f(''return z'')'])
hi @keyword cterm=bold gui=bold
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.str cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 11, 'hl_group': 'H1', 'priority': 105})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 5, 'hl_group': 'H1', 'priority': 110})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'f(''return z'')', 'y = 42'])
hi @number ctermfg=1 guifg=Red
hi @keyword ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.str ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @variable ctermfg=2 guifg=Green
hi @tshl.high ctermfg=2 guifg=Green
hi @tshl.low ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y'])
hi @tshl.low cterm=underline gui=underline
hi @tshl.bin ctermfg=2 guifg=Green
hi @variable ctermfg=1 guifg=Red
hi @string ctermbg=4 guibg=Blue
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.high cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }', 'x = ''n + 10'' .. y', 'local s = "x = 1 + y"', 'print("local v = w")'])
hi @string ctermbg=4 guibg=Blue
hi @number cterm=underline gui=underline
hi @tshl.str cterm=reverse gui=reverse
hi @tshl.bin ctermfg=2 guifg=Green
hi @variable ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'y = 42', 'print("local v = w")', 'f(''return z'')'])
hi @tshl.str ctermfg=2 guifg=Green
hi @variable ctermbg=4 guibg=Blue
hi @tshl.high cterm=underline gui=underline
hi @tshl.low cterm=underline gui=underline
hi @number cterm=italic gui=italic
hi @keyword ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 4, {'end_col': 7, 'hl_group': 'H1', 'priority': 120})
hi H1 ctermbg=4 guibg=Blue
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y'])
hi @string cterm=italic gui=italic
hi @keyword ctermfg=1 guifg=Red
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.high cterm=reverse gui=reverse
hi @number cterm=italic gui=italic
hi @variable ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 7, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 16, 'hl_group': 'H1', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 12, 'hl_group': 'H2', 'priority': 95})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'print("local v = w")', 'y = 42', 'local t = { "if a then b = 2 end", 3 }'])
hi @tshl.low ctermfg=2 guifg=Green
hi @variable ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.str ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @keyword ctermbg=4 guibg=Blue
hi @tshl.bin ctermfg=2 guifg=Green
hi @number cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }', 'f(''return z'')'])
hi @tshl.str ctermfg=2 guifg=Green
hi @tshl.low ctermfg=2 guifg=Green
hi @variable cterm=bold gui=bold
hi @tshl.bin cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 3, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 8, 'hl_group': 'H1', 'priority': 115})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 9, {'end_col': 13, 'hl_group': 'H1', 'priority': 115})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42', 'x = ''n + 10'' .. y'])
hi @number ctermfg=2 guifg=Green
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 9, 'hl_group': 'H2', 'priority': 105})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 9, {'end_col': 17, 'hl_group': 'H2', 'priority': 120})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")'])
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @string ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @keyword ctermfg=1 guifg=Red
hi @tshl.bin cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 10, 'hl_group': 'H1', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 14, 'hl_group': 'H1', 'priority': 105})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 11, 'hl_group': 'H1', 'priority': 100})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'local t = { "if a then b = 2 end", 3 }', 'x = ''n + 10'' .. y'])
hi @variable cterm=bold gui=bold
hi @tshl.high ctermfg=1 guifg=Red
hi @string ctermfg=2 guifg=Green
hi @tshl.bin cterm=bold gui=bold
hi @number ctermfg=1 guifg=Red
hi @keyword cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 19, 'hl_group': 'H1'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'f(''return z'')', 'y = 42', 'local t = { "if a then b = 2 end", 3 }'])
hi @tshl.low cterm=bold gui=bold
hi @tshl.str ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @string ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @variable cterm=underline gui=underline
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @number cterm=italic gui=italic
hi @tshl.bin cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'local s = "x = 1 + y"', 'local t = { "if a then b = 2 end", 3 }'])
hi @number cterm=bold gui=bold
hi @tshl.str ctermfg=2 guifg=Green
hi @string ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'local s = "x = 1 + y"'])
hi @tshl.bin ctermbg=4 guibg=Blue
hi @variable cterm=bold gui=bold
hi @tshl.str ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 15, 'hl_group': 'H1', 'priority': 110})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'y = 42'])
hi @number ctermbg=4 guibg=Blue
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @string cterm=underline gui=underline
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @keyword cterm=italic gui=italic
hi @variable cterm=italic gui=italic
hi @tshl.low cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 12, 'hl_group': 'H2', 'priority': 120})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'y = 42', 'x = ''n + 10'' .. y', 'f(''return z'')'])
hi @variable ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=bold gui=bold
hi @keyword cterm=underline gui=underline
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 6, 'hl_group': 'H1', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 4, {'end_col': 13, 'hl_group': 'H1', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 2, {'end_col': 8, 'hl_group': 'H2', 'priority': 90})
hi H1 cterm=underline gui=underline
hi H2 ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }', 'x = ''n + 10'' .. y', 'print("local v = w")', 'local s = "x = 1 + y"'])
hi @keyword cterm=underline gui=underline
hi @tshl.str ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @variable ctermbg=4 guibg=Blue
hi @tshl.low ctermfg=1 guifg=Red
hi @tshl.bin cterm=italic gui=italic
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @number ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }'])
hi @keyword cterm=reverse gui=reverse
hi @variable ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @number cterm=underline gui=underline
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low cterm=bold gui=bold
hi @tshl.str ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 6, 'hl_group': 'H2', 'priority': 120})
hi H1 cterm=reverse gui=reverse
hi H2 ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")'])
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @number cterm=bold gui=bold
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.str ctermbg=4 guibg=Blue
hi @tshl.low ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 9, 'hl_group': 'H2', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 9, {'end_col': 15, 'hl_group': 'H1'})
hi H1 cterm=reverse gui=reverse
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'y = 42', 'f(''return z'')', 'print("local v = w")'])
hi @tshl.high cterm=underline gui=underline
hi @number ctermfg=1 guifg=Red
hi @tshl.str ctermfg=1 guifg=Red
hi @string cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 4, {'end_col': 7, 'hl_group': 'H1', 'priority': 95})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'print("local v = w")', 'f(''return z'')', 'y = 42'])
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @keyword ctermfg=1 guifg=Red
hi @tshl.str cterm=underline gui=underline
hi @variable cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'y = 42', 'print("local v = w")'])
hi @variable cterm=underline gui=underline
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 10, {'end_col': 13, 'hl_group': 'H2', 'priority': 85})
hi H1 ctermfg=2 guifg=Green
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'local s = "x = 1 + y"', 'x = ''n + 10'' .. y', 'f(''return z'')'])
hi @tshl.bin cterm=underline gui=underline
hi @tshl.str cterm=bold gui=bold
hi @tshl.low ctermfg=2 guifg=Green
hi @number cterm=italic gui=italic
hi @string cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"'])
hi @tshl.bin ctermfg=2 guifg=Green
hi @string ctermfg=2 guifg=Green
hi @number ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.str ctermfg=1 guifg=Red
hi @variable ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @keyword cterm=reverse gui=reverse
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'x = ''n + 10'' .. y'])
hi @tshl.bin cterm=reverse gui=reverse
hi @tshl.high cterm=italic gui=italic
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @variable cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'f(''return z'')', 'x = ''n + 10'' .. y', 'local t = { "if a then b = 2 end", 3 }'])
hi @string cterm=underline gui=underline
hi @tshl.high ctermbg=4 guibg=Blue
hi @variable ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 9, {'end_col': 19, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 2, 'hl_group': 'H1', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 4, 'hl_group': 'H2', 'priority': 110})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42'])
hi @tshl.low cterm=italic gui=italic
hi @variable ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.high cterm=bold gui=bold
hi @number cterm=bold gui=bold
hi @keyword ctermbg=4 guibg=Blue
hi @tshl.str ctermfg=1 guifg=Red
hi @string cterm=underline gui=underline
hi @tshl.bin ctermfg=2 guifg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 6, 'hl_group': 'H2', 'priority': 120})
hi H1 ctermfg=2 guifg=Green
hi H2 ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'local t = { "if a then b = 2 end", 3 }', 'local s = "x = 1 + y"', 'x = ''n + 10'' .. y'])
hi @string cterm=reverse gui=reverse
hi @tshl.str cterm=italic gui=italic
hi @tshl.low cterm=underline gui=underline
hi @keyword cterm=reverse gui=reverse
hi @tshl.high ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 4, {'end_col': 15, 'hl_group': 'H2', 'priority': 125})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 9, {'end_col': 13, 'hl_group': 'H1', 'priority': 125})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 8, 'hl_group': 'H2', 'priority': 125})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")'])
hi @number cterm=underline gui=underline
hi @tshl.str ctermbg=4 guibg=Blue
hi @tshl.high ctermbg=4 guibg=Blue
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermfg=1 guifg=Red
hi @string cterm=underline gui=underline
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @variable ctermfg=1 ctermbg=2 guifg=Red guibg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'y = 42'])
hi @tshl.str ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high cterm=reverse gui=reverse
hi @tshl.bin cterm=italic gui=italic
hi @keyword ctermbg=4 guibg=Blue
hi @variable ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @string ctermfg=2 guifg=Green
hi @number ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 6, 'hl_group': 'H1', 'priority': 125})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 4, 'hl_group': 'H2', 'priority': 85})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'print("local v = w")', 'f(''return z'')', 'local t = { "if a then b = 2 end", 3 }'])
hi @number ctermbg=4 guibg=Blue
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @variable ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 17, 'hl_group': 'H1', 'priority': 90})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'x = ''n + 10'' .. y', 'print("local v = w")', 'local t = { "if a then b = 2 end", 3 }'])
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.str ctermfg=1 guifg=Red
hi @tshl.bin ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"'])
hi @number cterm=bold gui=bold
hi @string cterm=underline gui=underline
hi @tshl.bin ctermfg=1 guifg=Red
hi @variable cterm=reverse gui=reverse
hi @tshl.low ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'f(''return z'')'])
hi @keyword ctermfg=1 guifg=Red
hi @tshl.str ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @number ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @variable ctermfg=1 ctermbg=2 guifg=Red guibg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }'])
hi @variable ctermfg=1 guifg=Red
hi @tshl.str ctermfg=2 guifg=Green
hi @tshl.low cterm=reverse gui=reverse
hi @keyword ctermbg=4 guibg=Blue
hi @tshl.bin ctermfg=2 guifg=Green
hi @number cterm=bold gui=bold
hi @tshl.high ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'local t = { "if a then b = 2 end", 3 }', 'f(''return z'')'])
hi @number ctermbg=4 guibg=Blue
hi @tshl.low cterm=underline gui=underline
hi @variable cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 13, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 5, {'end_col': 9, 'hl_group': 'H2', 'priority': 90})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 1, {'end_col': 2, 'hl_group': 'H2', 'priority': 115})
hi H1 cterm=underline gui=underline
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42', 'print("local v = w")', 'f(''return z'')'])
hi @variable ctermbg=4 guibg=Blue
hi @tshl.high ctermfg=2 guifg=Green
hi @tshl.low cterm=reverse gui=reverse
hi @string ctermfg=2 guifg=Green
hi @tshl.str cterm=reverse gui=reverse
hi @number ctermbg=4 guibg=Blue
hi @tshl.bin ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 6, 'hl_group': 'H1', 'priority': 110})
hi H1 cterm=underline gui=underline
hi H2 ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'x = ''n + 10'' .. y', 'print("local v = w")'])
hi @tshl.high cterm=italic gui=italic
hi @variable ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @keyword cterm=bold gui=bold
hi @number ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @string cterm=underline gui=underline
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }'])
hi @tshl.str ctermbg=4 guibg=Blue
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @number cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 12, 'hl_group': 'H2', 'priority': 90})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 13, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 14, 'hl_group': 'H1'})
hi H1 cterm=underline gui=underline
hi H2 ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'x = ''n + 10'' .. y', 'y = 42'])
hi @number ctermfg=2 guifg=Green
hi @tshl.bin cterm=italic gui=italic
hi @tshl.str cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 6, {'end_col': 6, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 6, {'end_col': 6, 'hl_group': 'H2', 'priority': 105})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 0, {'end_col': 4, 'hl_group': 'H2'})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'local s = "x = 1 + y"', 'f(''return z'')', 'y = 42'])
hi @tshl.high ctermfg=2 guifg=Green
hi @tshl.str ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low ctermbg=4 guibg=Blue
hi @variable cterm=underline gui=underline
hi @tshl.bin ctermfg=2 guifg=Green
hi @keyword ctermfg=2 guifg=Green
hi @number cterm=reverse gui=reverse
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 1, {'end_col': 11, 'hl_group': 'H1', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 9, {'end_col': 13, 'hl_group': 'H2', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 6, {'end_col': 6, 'hl_group': 'H1', 'priority': 90})
hi H1 ctermfg=2 guifg=Green
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'local s = "x = 1 + y"', 'local t = { "if a then b = 2 end", 3 }', 'y = 42'])
hi @tshl.low cterm=bold gui=bold
hi @tshl.str ctermfg=1 guifg=Red
hi @tshl.bin cterm=bold gui=bold
hi @keyword ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @variable cterm=underline gui=underline
hi @tshl.high cterm=italic gui=italic
hi @string cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 10, {'end_col': 21, 'hl_group': 'H2', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 8, {'end_col': 14, 'hl_group': 'H1', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 0, {'end_col': 12, 'hl_group': 'H1', 'priority': 110})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'local t = { "if a then b = 2 end", 3 }', 'local s = "x = 1 + y"', 'print("local v = w")'])
hi @number cterm=underline gui=underline
hi @tshl.high ctermfg=2 guifg=Green
hi @tshl.str cterm=italic gui=italic
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @keyword ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42', 'x = ''n + 10'' .. y', 'f(''return z'')'])
hi @keyword ctermfg=1 guifg=Red
hi @tshl.str cterm=underline gui=underline
hi @tshl.low ctermfg=2 guifg=Green
hi @variable cterm=italic gui=italic
hi @number cterm=italic gui=italic
hi @string ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 2, {'end_col': 6, 'hl_group': 'H1', 'priority': 105})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 6, 'hl_group': 'H1', 'priority': 95})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42', 'x = ''n + 10'' .. y', 'f(''return z'')', 'local t = { "if a then b = 2 end", 3 }'])
hi @string cterm=underline gui=underline
hi @tshl.str cterm=bold gui=bold
hi @tshl.bin ctermbg=4 guibg=Blue
hi @variable cterm=reverse gui=reverse
hi @keyword cterm=bold gui=bold
hi @number cterm=reverse gui=reverse
hi @tshl.low cterm=italic gui=italic
hi @tshl.high ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42', 'local t = { "if a then b = 2 end", 3 }', 'f(''return z'')'])
hi @string cterm=bold gui=bold
hi @tshl.bin ctermfg=1 guifg=Red
hi @tshl.str cterm=underline gui=underline
hi @keyword cterm=reverse gui=reverse
hi @number ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 7, {'end_col': 13, 'hl_group': 'H1', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 6, 'hl_group': 'H1', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 10, {'end_col': 13, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'y = 42'])
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @string cterm=underline gui=underline
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.str cterm=reverse gui=reverse
hi @tshl.bin cterm=bold gui=bold
hi @variable cterm=italic gui=italic
hi @number ctermfg=1 guifg=Red
hi @tshl.low ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 6, 'hl_group': 'H2', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 6, 'hl_group': 'H1', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 6, 'hl_group': 'H2', 'priority': 105})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"'])
hi @tshl.high ctermfg=1 guifg=Red
hi @tshl.low cterm=underline gui=underline
hi @string ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @number ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @keyword ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @variable cterm=bold gui=bold
hi @tshl.bin cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 9, {'end_col': 19, 'hl_group': 'H2', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 2, {'end_col': 9, 'hl_group': 'H1', 'priority': 85})
hi H1 ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi H2 cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }', 'x = ''n + 10'' .. y', 'y = 42'])
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @keyword ctermfg=2 guifg=Green
hi @variable ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'local t = { "if a then b = 2 end", 3 }', 'f(''return z'')'])
hi @tshl.str cterm=reverse gui=reverse
hi @number cterm=italic gui=italic
hi @tshl.high ctermbg=4 guibg=Blue
hi @tshl.low ctermfg=1 guifg=Red
hi @string cterm=reverse gui=reverse
hi @variable ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'local s = "x = 1 + y"'])
hi @string cterm=bold gui=bold
hi @tshl.high cterm=bold gui=bold
hi @number ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @keyword cterm=reverse gui=reverse
hi @tshl.str ctermfg=1 guifg=Red
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'y = 42'])
hi @tshl.bin cterm=bold gui=bold
hi @number ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @variable cterm=italic gui=italic
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }', 'print("local v = w")', 'f(''return z'')', 'local s = "x = 1 + y"'])
hi @keyword ctermbg=4 guibg=Blue
hi @tshl.str cterm=reverse gui=reverse
hi @number cterm=underline gui=underline
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @variable cterm=reverse gui=reverse
hi @tshl.bin cterm=italic gui=italic
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 14, 'hl_group': 'H2', 'priority': 120})
hi H1 ctermbg=4 guibg=Blue
hi H2 cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'local s = "x = 1 + y"', 'x = ''n + 10'' .. y', 'print("local v = w")'])
hi @keyword ctermfg=1 guifg=Red
hi @tshl.str ctermfg=1 guifg=Red
hi @tshl.low ctermfg=2 guifg=Green
hi @number ctermfg=2 guifg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 10, {'end_col': 13, 'hl_group': 'H1', 'priority': 85})
hi H1 cterm=reverse gui=reverse
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y'])
hi @number cterm=underline gui=underline
hi @tshl.low ctermfg=1 guifg=Red
hi @tshl.bin cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")'])
hi @tshl.high ctermbg=4 guibg=Blue
hi @string ctermfg=1 guifg=Red
hi @number ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.str ctermfg=2 guifg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 7, 'hl_group': 'H2', 'priority': 105})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y'])
hi @keyword ctermfg=1 guifg=Red
hi @variable ctermbg=4 guibg=Blue
hi @number cterm=reverse gui=reverse
hi @tshl.str cterm=reverse gui=reverse
hi @tshl.low cterm=italic gui=italic
hi @tshl.bin cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 7, {'end_col': 12, 'hl_group': 'H1', 'priority': 125})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'y = 42', 'f(''return z'')', 'local s = "x = 1 + y"'])
hi @number ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.high cterm=italic gui=italic
hi @tshl.bin ctermfg=1 guifg=Red
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 8, {'end_col': 10, 'hl_group': 'H1', 'priority': 115})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 2, {'end_col': 13, 'hl_group': 'H1', 'priority': 125})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 2, {'end_col': 13, 'hl_group': 'H2', 'priority': 105})
hi H1 cterm=reverse gui=reverse
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42', 'local s = "x = 1 + y"'])
hi @tshl.high ctermbg=4 guibg=Blue
hi @tshl.str ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin cterm=underline gui=underline
hi @keyword ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low cterm=reverse gui=reverse
hi @variable cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'print("local v = w")'])
hi @tshl.str ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @keyword ctermbg=4 guibg=Blue
hi @tshl.bin ctermfg=2 guifg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 18, 'hl_group': 'H1'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 3, 'hl_group': 'H2', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 8, 'hl_group': 'H2', 'priority': 85})
hi H1 ctermfg=2 guifg=Green
hi H2 cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'y = 42', 'print("local v = w")'])
hi @tshl.str cterm=underline gui=underline
hi @tshl.bin ctermfg=2 guifg=Green
hi @tshl.low ctermbg=4 guibg=Blue
hi @string cterm=bold gui=bold
hi @keyword ctermfg=2 guifg=Green
hi @variable cterm=italic gui=italic
hi @number cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")'])
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @number ctermbg=4 guibg=Blue
hi @keyword ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'x = ''n + 10'' .. y', 'y = 42'])
hi @number ctermbg=4 guibg=Blue
hi @tshl.low ctermbg=4 guibg=Blue
hi @tshl.high cterm=bold gui=bold
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @string ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 7, {'end_col': 11, 'hl_group': 'H2', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 16, 'hl_group': 'H1', 'priority': 100})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }', 'y = 42', 'x = ''n + 10'' .. y'])
hi @tshl.high cterm=bold gui=bold
hi @tshl.low ctermbg=4 guibg=Blue
hi @keyword ctermfg=2 guifg=Green
hi @variable ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.str ctermbg=4 guibg=Blue
hi @tshl.bin cterm=underline gui=underline
hi @number cterm=reverse gui=reverse
hi @string cterm=italic gui=italic
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'y = 42', 'local t = { "if a then b = 2 end", 3 }'])
hi @tshl.bin cterm=italic gui=italic
hi @number ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @keyword cterm=italic gui=italic
hi @tshl.high ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }'])
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.str cterm=underline gui=underline
hi @number ctermfg=2 guifg=Green
hi @tshl.low cterm=italic gui=italic
hi @string cterm=italic gui=italic
hi @variable ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 5, 'hl_group': 'H1', 'priority': 125})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'f(''return z'')', 'y = 42', 'local t = { "if a then b = 2 end", 3 }'])
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.str ctermfg=1 guifg=Red
hi @number cterm=bold gui=bold
hi @variable ctermfg=2 guifg=Green
hi @keyword ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high cterm=underline gui=underline
hi @tshl.bin cterm=underline gui=underline
hi @string ctermfg=2 guifg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 7, 'hl_group': 'H1', 'priority': 125})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 1, {'end_col': 2, 'hl_group': 'H2', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 8, 'hl_group': 'H2', 'priority': 110})
hi H1 ctermfg=2 guifg=Green
hi H2 cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'x = ''n + 10'' .. y'])
hi @string cterm=reverse gui=reverse
hi @tshl.bin cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
hi @tshl.high cterm=italic gui=italic
hi @number ctermbg=4 guibg=Blue cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 0, {'end_col': 3, 'hl_group': 'H1', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 8, 'hl_group': 'H1', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 12, 'hl_group': 'H1', 'priority': 125})
hi H1 cterm=nocombine,underline gui=nocombine,underline
hi H2 cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')'])
hi @string cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
hi @tshl.str ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=nocombine gui=nocombine ctermfg=3 guifg=Yellow
hi @variable cterm=reverse gui=reverse
hi @keyword cterm=italic gui=italic
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 13, 'hl_group': 'H1', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 9, {'end_col': 12, 'hl_group': 'H2', 'priority': 85})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=nocombine,underline gui=nocombine,underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42', 'local t = { "if a then b = 2 end", 3 }'])
hi @tshl.low ctermfg=1 guifg=Red
hi @tshl.bin cterm=italic gui=italic
hi @keyword ctermfg=1 guifg=Red
hi @string ctermfg=2 guifg=Green
hi @variable cterm=bold gui=bold
hi @tshl.high cterm=italic gui=italic
hi @tshl.str cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'local t = { "if a then b = 2 end", 3 }', 'print("local v = w")', 'x = ''n + 10'' .. y'])
hi @tshl.bin cterm=italic gui=italic
hi @tshl.str ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }', 'print("local v = w")', 'y = 42', 'f(''return z'')'])
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.high cterm=reverse gui=reverse
hi @variable cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 5, {'end_col': 13, 'hl_group': 'H2', 'priority': 90})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 8, 'hl_group': 'H2', 'priority': 115})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 5, {'end_col': 13, 'hl_group': 'H2', 'priority': 95})
hi H1 ctermbg=4 guibg=Blue
hi H2 cterm=nocombine,underline gui=nocombine,underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }', 'y = 42'])
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @variable cterm=underline gui=underline
hi @keyword cterm=reverse gui=reverse
hi @number cterm=nocombine gui=nocombine ctermfg=3 guifg=Yellow
hi @tshl.low cterm=bold gui=bold
hi @tshl.str cterm=underline gui=underline
hi @string cterm=bold gui=bold
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'local t = { "if a then b = 2 end", 3 }'])
hi @variable ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @number cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
hi @string cterm=bold gui=bold
hi @tshl.low cterm=nocombine gui=nocombine ctermfg=3 guifg=Yellow
hi @tshl.str cterm=reverse gui=reverse
hi @keyword cterm=nocombine,underline gui=nocombine,underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'local t = { "if a then b = 2 end", 3 }', 'f(''return z'')', 'local s = "x = 1 + y"'])
hi @tshl.high cterm=italic gui=italic
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @variable cterm=underline gui=underline
hi @tshl.str ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }', 'local s = "x = 1 + y"', 'x = ''n + 10'' .. y'])
hi @tshl.high cterm=bold gui=bold
hi @variable ctermfg=1 guifg=Red
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @number cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }'])
hi @string cterm=bold gui=bold
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low cterm=nocombine gui=nocombine ctermfg=3 guifg=Yellow
hi @number cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 5, 'hl_group': 'H1', 'priority': 115})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 4, {'end_col': 15, 'hl_group': 'H2', 'priority': 120})
hi H1 ctermbg=4 guibg=Blue
hi H2 cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'local t = { "if a then b = 2 end", 3 }', 'y = 42'])
hi @tshl.str ctermbg=4 guibg=Blue
hi @tshl.bin cterm=underline gui=underline
hi @variable cterm=underline gui=underline
hi @tshl.low cterm=nocombine gui=nocombine ctermfg=3 guifg=Yellow
hi @number cterm=reverse gui=reverse
hi @keyword cterm=bold gui=bold
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 14, 'hl_group': 'H1', 'priority': 120})
hi H1 cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
hi H2 ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'y = 42'])
hi @string cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
hi @tshl.high ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.bin cterm=bold gui=bold
hi @tshl.str ctermfg=1 guifg=Red
hi @number cterm=nocombine,underline gui=nocombine,underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 5, {'end_col': 11, 'hl_group': 'H2', 'priority': 125})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 6, 'hl_group': 'H2', 'priority': 115})
hi H1 ctermbg=4 guibg=Blue cterm=bold gui=bold
hi H2 cterm=nocombine,underline gui=nocombine,underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'local s = "x = 1 + y"', 'x = ''n + 10'' .. y'])
hi @tshl.low ctermbg=4 guibg=Blue
hi @keyword cterm=underline gui=underline
hi @number ctermbg=4 guibg=Blue
hi @tshl.str cterm=reverse gui=reverse
hi @variable cterm=nocombine,underline gui=nocombine,underline
hi @tshl.high cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'print("local v = w")', 'local t = { "if a then b = 2 end", 3 }'])
hi @number ctermbg=4 guibg=Blue
hi @keyword cterm=nocombine,underline gui=nocombine,underline
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.str cterm=reverse gui=reverse
hi @variable ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin cterm=nocombine,underline gui=nocombine,underline
hi @tshl.high cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 8, {'end_col': 12, 'hl_group': 'H1', 'priority': 125})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=nocombine,underline gui=nocombine,underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'f(''return z'')', 'y = 42', 'x = ''n + 10'' .. y'])
hi @tshl.str ctermfg=2 guifg=Green
hi @variable ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @string ctermfg=1 guifg=Red
hi @tshl.low cterm=nocombine,underline gui=nocombine,underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'print("local v = w")'])
hi @variable cterm=underline gui=underline
hi @tshl.str ctermfg=1 guifg=Red
hi @keyword cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
hi @tshl.bin cterm=nocombine gui=nocombine ctermfg=3 guifg=Yellow
hi @number ctermbg=4 guibg=Blue
hi @tshl.low ctermfg=2 guifg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 17, 'hl_group': 'H1', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 11, 'hl_group': 'H2', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 4, {'end_col': 6, 'hl_group': 'H1', 'priority': 85})
hi H1 cterm=underline gui=underline
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'y = 42'])
hi @tshl.high cterm=reverse gui=reverse
hi @string cterm=nocombine,underline gui=nocombine,underline
hi @tshl.str ctermfg=2 guifg=Green
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @variable cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
hi @keyword cterm=italic gui=italic
hi @number cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
hi @tshl.bin cterm=nocombine,underline gui=nocombine,underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 6, 'hl_group': 'H1', 'priority': 90})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 17, 'hl_group': 'H2', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 2, {'end_col': 6, 'hl_group': 'H1', 'priority': 125})
hi H1 ctermfg=1 guifg=Red
hi H2 ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }'])
hi @variable ctermbg=4 guibg=Blue
hi @tshl.high cterm=underline gui=underline
hi @tshl.str cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
hi @string cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
hi @number cterm=nocombine,underline gui=nocombine,underline
hi @tshl.low ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @keyword ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'local s = "x = 1 + y"', 'y = 42', 'print("local v = w")'])
hi @tshl.bin ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @variable cterm=nocombine,underline gui=nocombine,underline
hi @keyword ctermfg=1 guifg=Red
hi @number cterm=bold gui=bold
hi @string cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
hi @tshl.low ctermfg=2 guifg=Green
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.str cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 2, {'end_col': 11, 'hl_group': 'H1', 'priority': 90})
hi H1 ctermbg=4 guibg=Blue
hi H2 cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }', 'f(''return z'')', 'x = ''n + 10'' .. y', 'local s = "x = 1 + y"'])
hi @number cterm=reverse gui=reverse
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @variable cterm=reverse gui=reverse
hi @tshl.str ctermfg=1 guifg=Red
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }'])
hi @keyword ctermbg=4 guibg=Blue
hi @tshl.bin cterm=bold gui=bold
hi @tshl.str cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
hi @string ctermfg=2 guifg=Green
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'local t = { "if a then b = 2 end", 3 }'])
hi @string cterm=nocombine,underline gui=nocombine,underline
hi @keyword ctermfg=2 guifg=Green
hi @tshl.bin ctermbg=4 guibg=Blue
hi @variable ctermbg=4 guibg=Blue
hi @tshl.str cterm=reverse gui=reverse
hi @number ctermfg=2 guifg=Green
hi @tshl.low cterm=underline gui=underline
hi @tshl.high cterm=reverse gui=reverse
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 10, {'end_col': 15, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 13, 'hl_group': 'H2', 'priority': 110})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 5, {'end_col': 10, 'hl_group': 'H1', 'priority': 90})
hi H1 cterm=nocombine gui=nocombine ctermfg=3 guifg=Yellow
hi H2 cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'local t = { "if a then b = 2 end", 3 }'])
hi @keyword cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @number ctermfg=2 guifg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 9, {'end_col': 17, 'hl_group': 'H1', 'priority': 125})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')'])
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @variable ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.low ctermbg=4 guibg=Blue
hi @keyword ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 8, 'hl_group': 'H2', 'priority': 105})
hi H1 cterm=underline gui=underline
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local t = { "if a then b = 2 end", 3 }', 'local s = "x = 1 + y"'])
hi @tshl.high ctermfg=1 guifg=Red
hi @string cterm=nocombine gui=nocombine ctermfg=3 guifg=Yellow
hi @tshl.low cterm=nocombine,underline gui=nocombine,underline
hi @keyword ctermbg=4 guibg=Blue
hi @tshl.bin ctermbg=4 guibg=Blue
hi @number ctermfg=2 guifg=Green
hi @variable cterm=reverse gui=reverse
hi @tshl.str cterm=nocombine,underline gui=nocombine,underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'local s = "x = 1 + y"', 'y = 42'])
hi @tshl.bin cterm=italic gui=italic
hi @keyword cterm=bold gui=bold
hi @tshl.low cterm=underline gui=underline
hi @string ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'print("local v = w")', 'y = 42', 'x = ''n + 10'' .. y'])
hi @keyword cterm=nocombine gui=nocombine ctermfg=3 guifg=Yellow
hi @string ctermfg=1 guifg=Red
hi @number cterm=italic gui=italic
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")'])
hi @variable cterm=italic gui=italic
hi @number cterm=reverse gui=reverse
hi @keyword cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
hi @tshl.str cterm=bold gui=bold
hi @tshl.low cterm=underline gui=underline
hi @tshl.high cterm=underline gui=underline
hi @string ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 10, {'end_col': 14, 'hl_group': 'H1', 'priority': 85})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 9, {'end_col': 11, 'hl_group': 'H1', 'priority': 120})
hi H1 cterm=reverse gui=reverse
hi H2 cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y', 'f(''return z'')', 'local t = { "if a then b = 2 end", 3 }', 'local s = "x = 1 + y"'])
hi @keyword cterm=underline gui=underline
hi @string ctermfg=2 guifg=Green
hi @number cterm=bold gui=bold
hi @tshl.str cterm=italic gui=italic
hi @tshl.bin cterm=reverse gui=reverse
hi @tshl.low ctermfg=2 guifg=Green
hi @variable ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'local s = "x = 1 + y"', 'y = 42'])
hi @keyword ctermfg=2 guifg=Green
hi @string ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.low cterm=reverse gui=reverse
hi @tshl.bin cterm=underline gui=underline
hi @tshl.high cterm=nocombine,underline gui=nocombine,underline
hi @variable cterm=bold gui=bold
hi @tshl.str ctermbg=4 guibg=Blue
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 1, {'end_col': 6, 'hl_group': 'H1', 'priority': 100})
silent! call nvim_buf_set_extmark(0, g:ns, 1, 8, {'end_col': 20, 'hl_group': 'H1', 'priority': 90})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 8, {'end_col': 12, 'hl_group': 'H1', 'priority': 105})
hi H1 ctermfg=2 guifg=Green
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x = ''n + 10'' .. y'])
hi @tshl.bin ctermfg=1 guifg=Red
hi @number cterm=italic gui=italic
hi @variable cterm=bold gui=bold
hi @tshl.high cterm=nocombine gui=nocombine ctermfg=3 guifg=Yellow
hi @string cterm=underline gui=underline
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'y = 42', 'f(''return z'')', 'x = ''n + 10'' .. y'])
hi @variable cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
hi @tshl.bin cterm=reverse gui=reverse
hi @tshl.low cterm=bold gui=bold
hi @number cterm=bold gui=bold
hi @keyword cterm=reverse gui=reverse
hi @string cterm=nocombine gui=nocombine ctermfg=3 guifg=Yellow
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 6, {'end_col': 11, 'hl_group': 'H1', 'priority': 115})
hi H1 ctermbg=4 guibg=Blue
hi H2 cterm=nocombine gui=nocombine ctermfg=3 guifg=Yellow
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'x = ''n + 10'' .. y'])
hi @tshl.high cterm=underline gui=underline
hi @number ctermfg=1 guifg=Red
hi @tshl.bin cterm=bold gui=bold
hi @variable cterm=italic gui=italic
hi @tshl.str ctermbg=4 guibg=Blue
hi @string cterm=nocombine gui=nocombine ctermfg=3 guifg=Yellow
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 9, {'end_col': 10, 'hl_group': 'H1', 'priority': 85})
hi H1 cterm=nocombine gui=nocombine ctermfg=3 guifg=Yellow
hi H2 cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['local s = "x = 1 + y"', 'f(''return z'')', 'x = ''n + 10'' .. y', 'local t = { "if a then b = 2 end", 3 }'])
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @string cterm=italic gui=italic
hi @tshl.str cterm=nocombine,underline gui=nocombine,underline
hi @tshl.low cterm=italic gui=italic
hi @keyword cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
hi @number cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 3, 3, {'end_col': 14, 'hl_group': 'H1', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 3, 6, {'end_col': 18, 'hl_group': 'H2', 'priority': 110})
hi H1 cterm=reverse gui=reverse
hi H2 ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42'])
hi @keyword cterm=reverse gui=reverse
hi @number ctermfg=2 guifg=Green
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @variable ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @string cterm=reverse gui=reverse
hi @tshl.str ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.high cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['print("local v = w")', 'local t = { "if a then b = 2 end", 3 }', 'x = ''n + 10'' .. y'])
hi @string cterm=reverse gui=reverse
hi @tshl.low ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @keyword cterm=italic gui=italic
hi @tshl.high cterm=nocombine,underline gui=nocombine,underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 2, 10, {'end_col': 17, 'hl_group': 'H1', 'priority': 125})
silent! call nvim_buf_set_extmark(0, g:ns, 2, 3, {'end_col': 15, 'hl_group': 'H2', 'priority': 125})
hi H1 ctermfg=1 guifg=Red
hi H2 cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'print("local v = w")', 'x = ''n + 10'' .. y'])
hi @tshl.bin ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @tshl.str ctermfg=2 guifg=Green
hi @number ctermfg=2 guifg=Green
hi @keyword cterm=nocombine gui=nocombine ctermfg=3 guifg=Yellow
hi @tshl.high ctermbg=4 guibg=Blue cterm=bold gui=bold
hi @variable cterm=underline gui=underline
hi @tshl.low ctermfg=1 guifg=Red
hi @string cterm=underline gui=underline
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 1, 6, {'end_col': 15, 'hl_group': 'H2', 'priority': 95})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 9, {'end_col': 13, 'hl_group': 'H1', 'priority': 85})
hi H1 ctermfg=2 guifg=Green
hi H2 ctermbg=4 guibg=Blue cterm=bold gui=bold
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['f(''return z'')', 'local t = { "if a then b = 2 end", 3 }'])
hi @number ctermfg=1 guifg=Red
hi @tshl.high cterm=underline gui=underline
hi @keyword cterm=reverse gui=reverse
hi @tshl.bin cterm=nocombine,underline gui=nocombine,underline
hi @tshl.str cterm=reverse gui=reverse
hi @string ctermfg=1 ctermbg=2 guifg=Red guibg=Green
hi @variable ctermfg=1 guifg=Red
hi @tshl.low ctermbg=4 guibg=Blue
redraw!
let g:d = Win()
echo g:d
"---
set nonu noru nosc nosmd tgc
set ft=lua
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['y = 42'])
hi @tshl.high cterm=nocombine,underline gui=nocombine,underline
hi @tshl.str cterm=bold gui=bold
hi @string ctermfg=1 ctermbg=2 guifg=Red guibg=Green
let g:ns = nvim_create_namespace('t')
silent! call nvim_buf_set_extmark(0, g:ns, 0, 3, {'end_col': 6, 'hl_group': 'H1', 'priority': 120})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 1, {'end_col': 5, 'hl_group': 'H2'})
silent! call nvim_buf_set_extmark(0, g:ns, 0, 6, {'end_col': 6, 'hl_group': 'H2'})
hi H1 ctermbg=4 guibg=Blue
hi H2 cterm=reverse gui=reverse
redraw!
let g:d = Win()
echo g:d
