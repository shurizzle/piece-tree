set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'alpha beta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['x', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['·', 'Todo'], ['XY', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! vl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'alpha beta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['ZZZZZZ', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! $"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['abc', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['·', 'Visual'], ['x', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! e"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'bbbbbbbbbbbbbbbbbbb', 'ab cd ef gh'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Todo', 'end_col': 15})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['·', 'Visual'], [' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Search', 'end_col': 14})
let g:r = []
normal! gg0
silent! execute "normal! lllll"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! lllll"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 26, {'virt_text': [['é', 'Error'], ['→→', ['NonText', 'Search']]], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 16, {'virt_text': [['→→']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['x'], ['x', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
silent! execute "normal! gk"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['abc', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['x'], ['a\tb', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['ZZZZZZ'], ['abc', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! $h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'alpha beta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['XY', ['Error', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['é'], [' ', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! ihello"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gj"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['tab	here	x', 'ab cd ef gh', '  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 12, {'virt_text': [['x'], ['·']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['abc', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000, 'right_gravity': v:false, 'hl_group': 'Error', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['XY'], ['x', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['abc', 'Comment'], ['long text here', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text ünï with wide'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 28, {'virt_text': [['→→', 'Error'], ['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['·'], ['abc']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! v$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['é'], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! v$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', '  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 24, {'virt_text': [['x', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['abc', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [[' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(2, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['é', 'Comment'], ['a\tb', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 6})
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['→→', 'Search'], ['ZZZZZZ', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! G"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
set list
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'dddddddddddddddddddddddddddddddddddddddd', '日本語 text ünï with wide'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 26, {'virt_text': [['long text here', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(3, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'ab cd ef gh', 'tab	here	x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 8, {'virt_text': [['XY', 'Comment'], ['a\tb', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Todo', 'end_col': 8})
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['abc', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['long text here', ['Visual', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', '  indented line', 'ab cd ef gh'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['x'], ['abc', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 15})
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['abc', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 2l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(3, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'alpha beta gamma delta epsilon zeta eta theta', '  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 40, {'virt_text': [['a\tb', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'NonText', 'end_col': 40})
let g:r = []
normal! gg0
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta', 'x', 'tab	here	x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['→→'], ['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['·', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! g0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 3h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set lbr
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [[' ', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['→→'], [' ', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
silent! execute "normal! ihello"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! $h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! g0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['abc', 'Error'], ['·', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [[' ', 'NonText'], ['x', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>jlld"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['·'], ['x', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Search', 'end_col': 13})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['→→', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
silent! execute "normal! ihello"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! w"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'alpha beta gamma delta epsilon zeta eta theta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 32, {'virt_text': [['abc'], ['abc', ['Comment', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 17, {'virt_text': [['long text here', ['Visual', 'Error']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'hl_group': 'Todo', 'end_col': 18})
let g:r = []
normal! gg0
silent! execute "normal! vl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['x', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! gk"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'bbbbbbbbbbbbbbbbbbb', '  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [[' ', ['NonText', 'Visual']], [' ', ['Directory', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 18, {'virt_text': [['abc', ['Comment', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false, 'hl_group': 'Visual', 'end_col': 19})
call nvim_buf_set_extmark(0, ns, 0, 27, {'virt_text': [['·'], ['x', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
silent! execute "normal! A"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 35, {'virt_text': [[' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! g$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['x', 'Comment'], ['→→', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['XY', ['Visual', 'Error']], ['long text here', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['XY', 'Comment'], ['long text here', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'hl_group': 'Search', 'end_col': 6})
let g:r = []
normal! gg0
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [[' ', 'NonText'], ['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['XY'], ['a\tb', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! lllll"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ^"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['XY', 'Directory'], ['a\tb', ['Error', 'Directory']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['a\tb'], ['XY', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! 3h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! $h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['abc', ['Visual', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! $h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['ZZZZZZ', 'Directory'], ['ZZZZZZ', ['Comment', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ'], ['·', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! ix"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! g$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'alpha beta', '  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['a\tb', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 2, {'virt_text': [['x'], ['x', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000, 'hl_group': 'Todo', 'end_col': 15})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [[' ', 'NonText'], ['é', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Error', 'end_col': 29})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['XY', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! ^"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['long text here', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'NonText', 'end_col': 9})
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['é', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['·', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! vl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! vl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '日本語 text ünï with wide', 'alpha beta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 45, {'virt_text': [['x'], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 45})
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [['abc', ['Directory', 'Error']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 42, {'virt_text': [['→→'], ['long text here', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['ZZZZZZ', 'NonText'], ['ZZZZZZ', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['é', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [[' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(3, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'ab cd ef gh', '日本語 text ünï with wide'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['→→', ['Search', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false, 'hl_group': 'Visual', 'end_col': 6})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['a\tb', 'Search'], ['a\tb', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
silent! execute "normal! ^"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['é', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096, 'right_gravity': v:false, 'hl_group': 'Directory', 'end_col': 16})
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 20, {'virt_text': [['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['long text here', ['Todo', 'Comment']]], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', '日本語 text ünï with wide', 'alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [['ZZZZZZ', 'Directory'], [' ', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 23, {'virt_text': [['XY'], ['é']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['→→', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(2, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! b"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['a\tb', 'Todo'], ['long text here', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['a\tb', 'Visual'], ['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', '日本語 text ünï with wide'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['abc', ['Comment', 'Directory']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['long text here', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['abc', 'NonText'], ['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(3, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>jlld"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'ab cd ef gh', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['a\tb', ['Visual', 'NonText']], ['XY', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! 3h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['tab	here	x', 'aaaaaaaaaaaaaaaaaaaa', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['XY', 'Visual'], ['é', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['a\tb', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(3, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['XY'], ['a\tb', ['NonText', 'Comment']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'dddddddddddddddddddddddddddddddddddddddd', '  indented line'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 14, {'virt_text': [['long text here'], ['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! G"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 18, {'virt_text': [['XY'], [' ', ['Error', 'Search']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(2, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ', 'Directory'], [' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'hl_group': 'Error', 'end_col': 8})
let g:r = []
normal! gg0
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 33, {'virt_text': [['x']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'tab	here	x', 'x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['XY', ['Search', 'Todo']], ['x', ['Todo', 'Search']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 14})
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['é', 'Comment'], ['XY', ['NonText', 'Search']]], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(3, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(3, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['XY', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['→→', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000, 'right_gravity': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'ab cd ef gh'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 28, {'virt_text': [['a\tb'], ['→→', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['é'], ['é', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10, 'right_gravity': v:false, 'hl_group': 'Search', 'end_col': 10})
call nvim_buf_set_extmark(0, ns, 2, 5, {'virt_text': [['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '  indented line', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['→→', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 26, {'virt_text': [['long text here']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 24, {'virt_text': [['é', 'Todo'], ['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10, 'hl_group': 'Directory', 'end_col': 44})
let g:r = []
normal! gg0
silent! execute "normal! $"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [[' ', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['a\tb', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'x', 'tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 3, {'virt_text': [[' ', 'Directory'], ['é']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['XY', 'Comment'], ['x', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['→→', ['Todo', 'Error']], ['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! lllll"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! A"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['tab	here	x', '  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['long text here'], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Error', 'end_col': 8})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta', '  indented line', '日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['x', 'Visual'], ['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(3, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['a\tb'], ['·', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 30, {'virt_text': [['x', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000, 'hl_group': 'Error', 'end_col': 37})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! e"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ix"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! v$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['x', 'Visual'], ['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['XY'], ['abc', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['long text here'], ['ZZZZZZ', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 11})
let g:r = []
normal! gg0
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 28, {'virt_text': [['XY', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['x', 'aaaaaaaaaaaaaaaaaaaa', 'tab	here	x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [[' ', 'Error'], ['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Todo', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 2, 8, {'virt_text': [['a\tb'], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'ab cd ef gh', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['é', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>jlld"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ^"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['é'], ['ZZZZZZ', ['Comment', 'Comment']]], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! G"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 13, {'virt_text': [[' ', ['Error', 'Todo']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! g$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! k"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['long text here']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['long text here'], ['a\tb', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 13})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['x', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
let g:r = []
normal! gg0
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['x', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! G"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ^"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['ZZZZZZ', ['Error', 'Todo']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! G"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['a\tb', ['Directory', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [[' ', 'Visual'], ['é', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! k"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['·']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['abc', 'Visual'], ['é', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['x'], ['x']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['tab	here	x', '日本語 text ünï with wide', 'alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 25, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(3, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', '日本語 text ünï with wide', 'ab cd ef gh'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 17, {'virt_text': [['ZZZZZZ', 'Comment'], ['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'NonText', 'end_col': 25})
call nvim_buf_set_extmark(0, ns, 2, 11, {'virt_text': [['ZZZZZZ', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(2, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! g0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(3, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['abc'], [' ', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
call cursor(2, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 2l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['x', 'alpha beta', '日本語 text ünï with wide'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['XY', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Todo', 'end_col': 1})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['XY', ['Search', 'Search']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
let g:r = []
normal! gg0
call cursor(2, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! A"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', 'x', '  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 14, {'virt_text': [['x', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 15, {'virt_text': [['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['abc'], ['ZZZZZZ', ['NonText', 'Comment']]], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false, 'hl_group': 'Error', 'end_col': 1})
let g:r = []
normal! gg0
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'tab	here	x', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['a\tb', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 22, {'virt_text': [['→→'], ['long text here', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(2, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['→→'], ['x']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['a\tb'], ['→→', ['Directory', 'Error']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ'], [' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 0})
let g:r = []
normal! gg0
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'tab	here	x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['XY', 'Error'], ['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['ZZZZZZ', 'Search'], ['abc', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(2, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'dddddddddddddddddddddddddddddddddddddddd', 'x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [[' ', ['Todo', 'Comment']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
silent! execute "normal! ihello"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'ab cd ef gh', 'aaaaaaaaaaaaaaaaaaaa'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 15, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000, 'right_gravity': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! gg"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['  indented line', 'dddddddddddddddddddddddddddddddddddddddd', '日本語 text ünï with wide'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 20, {'virt_text': [['ZZZZZZ', 'Search'], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['XY', 'NonText'], ['abc', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['·']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['é', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! w"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'x', 'tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['abc']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [[' ']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
set lbr
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '日本語 text ünï with wide', 'tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 6, {'virt_text': [['ZZZZZZ', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['abc', 'Todo'], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'hl_group': 'Search', 'end_col': 1})
let g:r = []
normal! gg0
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', '  indented line'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['→→', 'Comment'], ['·', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['ab cd ef gh', 'aaaaaaaaaaaaaaaaaaaa', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Visual', 'end_col': 9})
call nvim_buf_set_extmark(0, ns, 2, 25, {'virt_text': [['XY', 'Comment'], ['é']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['  indented line', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['é', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>jl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set cul
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['ZZZZZZ', 'Todo'], ['é', ['Directory', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [[' ', 'Comment'], ['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
silent! execute "normal! l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['ZZZZZZ', ['Error', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(2, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! lllll"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
set list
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['x', ['Search', 'Comment']], [' ', ['Error', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['long text here', ['Search', 'Error']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gg"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! g$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', '  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [[' ', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 7, {'virt_text': [['é', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! v$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 13, {'virt_text': [['·', 'NonText'], ['XY', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['ZZZZZZ', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['XY', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Error', 'end_col': 11})
let g:r = []
normal! gg0
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 17, {'virt_text': [['é', ['Todo', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['a\tb', 'Search'], ['·', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['a\tb', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false, 'hl_group': 'Comment', 'end_col': 27})
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['x', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 13, {'virt_text': [['long text here', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Error', 'end_col': 13})
let g:r = []
normal! gg0
silent! execute "normal! 3h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', 'bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 16, {'virt_text': [['long text here'], ['x', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 12, {'virt_text': [['·', 'Visual'], ['abc', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'hl_group': 'Error', 'end_col': 19})
let g:r = []
normal! gg0
call cursor(2, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['abc']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['abc', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [[' '], ['·', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! $"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'alpha beta gamma delta epsilon zeta eta theta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['é', ['Directory', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'alpha beta gamma delta epsilon zeta eta theta', 'dddddddddddddddddddddddddddddddddddddddd'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [['x', ['Search', 'Search']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['é', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 24, {'virt_text': [['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
silent! execute "normal! gg"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gk"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['é', 'NonText'], ['x', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['abc', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['ZZZZZZ', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 8})
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set list
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['é'], ['XY', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! lllll"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', '日本語 text ünï with wide', 'alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 23, {'virt_text': [['long text here'], ['ZZZZZZ', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
let g:r = []
normal! gg0
silent! execute "normal! $h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gj"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['  indented line', 'ab cd ef gh', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 14, {'virt_text': [[' ', ['Error', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['·'], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set bri
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', '  indented line', 'tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['XY'], ['é', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 16})
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [['XY', 'Search'], ['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'hl_group': 'NonText', 'end_col': 9})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [[' ', ['Todo', 'Directory']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! $h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ix"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['a\tb', ['NonText', 'Search']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'hl_group': 'Search', 'end_col': 4})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['XY', 'Visual'], ['ZZZZZZ', ['Visual', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'hl_group': 'Search', 'end_col': 7})
let g:r = []
normal! gg0
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gg"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['ab cd ef gh', 'alpha beta', 'x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['abc', 'NonText'], ['ZZZZZZ', ['Search', 'Todo']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['abc', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
silent! execute "normal! vl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! e"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['XY', 'Comment'], [' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['a\tb', ['Error', 'Todo']], ['ZZZZZZ', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(2, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 3h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 2l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'alpha beta', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 17, {'virt_text': [['·', 'Visual'], ['é', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
silent! execute "normal! e"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! v$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', 'alpha beta', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 34, {'virt_text': [['é', ['Directory', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [[' ']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(3, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! A"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [[' ', ['Comment', 'Visual']], ['→→', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 27, {'virt_text': [['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
silent! execute "normal! ihello"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'alpha beta', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['x'], ['·', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['XY', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['XY', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'right_gravity': v:false, 'hl_group': 'Search', 'end_col': 7})
let g:r = []
normal! gg0
call cursor(2, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['日本語 text ünï with wide', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 42, {'virt_text': [['abc', 'Todo'], ['é', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 2, 11, {'virt_text': [['a\tb', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', '日本語 text ünï with wide', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['long text here'], [' ', ['Visual', 'Comment']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! g0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set bri
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 15, {'virt_text': [['→→'], ['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 36, {'virt_text': [['a\tb', 'Comment'], ['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['XY'], ['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'tab	here	x', 'alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['é'], ['XY', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['XY', 'Directory'], ['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(3, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'tab	here	x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['é', 'Visual'], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! g0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gg"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', '  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['abc', 'Todo'], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! e"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', '日本語 text ünï with wide'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 23, {'virt_text': [['é'], ['ZZZZZZ', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'alpha beta', 'tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 8, {'virt_text': [['·', 'Todo'], ['XY', ['Error', 'Comment']]], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(3, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! w"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gj"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['ZZZZZZ', 'Search'], ['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['  indented line'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['é', 'Visual'], [' ', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Error', 'end_col': 7})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['a\tb'], ['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 21, {'virt_text': [['abc', 'NonText'], ['XY', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 45, {'virt_text': [['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['XY', ['Directory', 'Error']]], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! v$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! $h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set cul
set bri
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'ab cd ef gh', 'alpha beta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [[' ', 'Search'], ['a\tb', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['a\tb', 'Error'], ['long text here']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['XY', 'Error'], ['abc', ['NonText', 'Comment']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Error', 'end_col': 8})
call nvim_buf_set_extmark(0, ns, 1, 14, {'virt_text': [['é', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(2, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set bri
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['é', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['→→']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! vl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set list
set lbr
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'alpha beta gamma delta epsilon zeta eta theta', 'ab cd ef gh'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 4, {'virt_text': [['long text here', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false, 'hl_group': 'Directory', 'end_col': 7})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['a\tb', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>jl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(3, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! $"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['abc', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! G"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 43, {'virt_text': [['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['long text here', ['Search', 'Search']], ['abc', ['Comment', 'Error']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
let g:r = []
normal! gg0
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '日本語 text ünï with wide'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 40, {'virt_text': [['abc', 'NonText'], ['·', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
let g:r = []
normal! gg0
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'ab cd ef gh', 'x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['é', 'Todo'], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(3, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! g0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'bbbbbbbbbbbbbbbbbbb', '  indented line'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 28, {'virt_text': [['é'], ['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 35, {'virt_text': [['x', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'right_gravity': v:false, 'hl_group': 'Search', 'end_col': 35})
let g:r = []
normal! gg0
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! vl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta', 'aaaaaaaaaaaaaaaaaaaa'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [[' ', ['Directory', 'Comment']], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['abc', 'Error'], ['→→', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['XY', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10, 'hl_group': 'Visual', 'end_col': 10})
let g:r = []
normal! gg0
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['é', 'Directory'], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['XY', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 22, {'virt_text': [['x', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! 2l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set list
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
call setline(1, ['alpha beta', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['XY', 'Comment'], [' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Comment', 'end_col': 11})
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', '日本語 text ünï with wide', 'ab cd ef gh'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 26, {'virt_text': [['x', ['Visual', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['→→', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! A"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 2l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['abc', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(2, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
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
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['·', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! G"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ihello"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '  indented line', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 16, {'virt_text': [['a\tb'], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['abc'], ['abc', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 36, {'virt_text': [['XY', 'Error'], ['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>jlld"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [[' ', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! G"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['ZZZZZZ', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['XY'], ['x', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! ^"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 2l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['  indented line', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', 'alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['XY'], ['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['long text here', 'Error'], ['long text here', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! vl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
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
call setline(1, ['alpha beta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['ZZZZZZ', 'Error'], ['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['·', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ix"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set cul
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [[' '], ['·', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['long text here', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['a\tb'], ['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['abc', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', 'tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! $"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ^"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set list
set bri
set lbr
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'bbbbbbbbbbbbbbbbbbb', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 6, {'virt_text': [['abc'], ['x', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 2, 5, {'virt_text': [['ZZZZZZ'], ['abc', ['Todo', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['XY', 'NonText'], ['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
silent! execute "normal! vl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'bbbbbbbbbbbbbbbbbbb', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 35, {'virt_text': [[' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Todo', 'end_col': 35})
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', '  indented line', 'tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 4, {'virt_text': [['·', 'Visual'], ['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 2, 2, {'virt_text': [['ZZZZZZ', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
let g:r = []
normal! gg0
silent! execute "normal! g$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 31, {'virt_text': [['ZZZZZZ', ['Directory', 'Visual']], ['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 12, {'virt_text': [['é', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['abc', 'Directory'], [' ', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(2, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['x', 'Error'], [' ', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Search', 'end_col': 10})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['→→', ['Visual', 'Todo']], ['long text here']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! ix"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! A"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set list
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [[' ', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! 2l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 27, {'virt_text': [['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 28, {'virt_text': [['é'], ['·', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(2, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', '  indented line', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['é', ['Error', 'NonText']], ['→→', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(3, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! v$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['long text here', ['Visual', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['·']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 20, {'virt_text': [['→→']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! G"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['·']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['é']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [[' ', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Directory', 'end_col': 19})
let g:r = []
normal! gg0
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', 'dddddddddddddddddddddddddddddddddddddddd', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['a\tb', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 2, 17, {'virt_text': [['→→'], ['long text here', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 20})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! lllll"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['x', ['Comment', 'Visual']], ['x']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['é', 'Directory'], ['ZZZZZZ', ['Search', 'Comment']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['XY'], ['→→', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 12, {'virt_text': [['é']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['long text here']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['XY', 'Todo'], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! A"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['x', 'tab	here	x', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['a\tb', ['Error', 'NonText']], ['é', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['x', 'Comment'], ['·', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! v$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 7, {'virt_text': [[' ', 'Search'], [' ', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'hl_group': 'Visual', 'end_col': 9})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['ZZZZZZ', 'Todo'], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10, 'hl_group': 'Directory', 'end_col': 11})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['long text here', 'Search'], ['·']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['x', '  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['a\tb'], ['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 13})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! 3h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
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
call setline(1, ['tab	here	x', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['a\tb', 'Todo'], ['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['→→', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['long text here']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! ^"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', 'alpha beta', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['→→'], ['x', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 2, 15, {'virt_text': [['x', 'Todo'], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(3, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'tab	here	x', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 30, {'virt_text': [['XY', 'Error'], ['long text here', ['Directory', 'Directory']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000, 'hl_group': 'Error', 'end_col': 31})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [[' '], ['abc', ['Search', 'Error']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['x', 'Todo'], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
silent! execute "normal! vl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['x', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [[' ', ['Visual', 'Todo']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 25, {'virt_text': [['ZZZZZZ', ['Search', 'Search']], ['x', ['Search', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
silent! execute "normal! g0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['é', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['ZZZZZZ', ['Visual', 'Directory']], ['long text here', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 16})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'NonText', 'end_col': 18})
let g:r = []
normal! gg0
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['→→'], ['x', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['x'], ['ZZZZZZ', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! ix"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
set bri
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [[' ', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 34, {'virt_text': [['→→'], ['XY', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['ZZZZZZ', 'Todo'], ['·']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! A"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
set list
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['ZZZZZZ', 'Comment'], ['x', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! $h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 33, {'virt_text': [['é', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['XY', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false, 'hl_group': 'NonText', 'end_col': 43})
call nvim_buf_set_extmark(0, ns, 0, 23, {'virt_text': [['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'x', 'ab cd ef gh'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 4, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['é', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['·', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['long text here'], ['long text here', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gj"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 7, {'virt_text': [['·', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['a\tb', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [[' '], ['XY', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 24, {'virt_text': [['a\tb', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 25, {'virt_text': [['long text here', 'Directory'], ['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['abc'], [' ']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! w"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'tab	here	x', 'ab cd ef gh'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 6, {'virt_text': [['XY', ['Visual', 'Todo']], [' ', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['x', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['ZZZZZZ'], ['x', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false, 'hl_group': 'Todo', 'end_col': 9})
let g:r = []
normal! gg0
call cursor(3, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ihello"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', '日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 22, {'virt_text': [['x', 'Error'], ['→→', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 1, 14, {'virt_text': [['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(2, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 24, {'virt_text': [['XY'], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 2, 30, {'virt_text': [['XY', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['ZZZZZZ', 'Visual'], ['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
let g:r = []
normal! gg0
silent! execute "normal! gk"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'alpha beta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [[' ', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['é', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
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
call setline(1, ['alpha beta', 'dddddddddddddddddddddddddddddddddddddddd', '  indented line'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 2, {'virt_text': [['long text here', 'Directory'], [' ', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['→→'], [' ', ['NonText', 'Comment']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 35, {'virt_text': [['abc', 'Visual'], ['ZZZZZZ', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
silent! execute "normal! ihello"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 21, {'virt_text': [['→→', 'NonText'], ['→→', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! G"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'alpha beta', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['é'], ['→→', ['Todo', 'Directory']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Error', 'end_col': 15})
let g:r = []
normal! gg0
silent! execute "normal! g$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gj"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 32, {'virt_text': [['x', ['Todo', 'Todo']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['abc', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['ZZZZZZ', 'Directory'], ['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Error', 'end_col': 8})
let g:r = []
normal! gg0
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! k"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [[' ', 'Search'], ['XY', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
silent! execute "normal! e"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['XY', 'NonText'], ['ZZZZZZ', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['tab	here	x', 'bbbbbbbbbbbbbbbbbbb', 'ab cd ef gh'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['·', ['Todo', 'Directory']], ['ZZZZZZ', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>jl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! $h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['x', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
silent! execute "normal! v$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', '  indented line', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 14, {'virt_text': [['a\tb', ['Todo', 'Directory']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
silent! execute "normal! G"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'ab cd ef gh', '  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['XY', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Error', 'end_col': 13})
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['é'], ['abc', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
let g:r = []
normal! gg0
silent! execute "normal! $"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['x'], ['XY', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false, 'hl_group': 'Visual', 'end_col': 2})
let g:r = []
normal! gg0
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'x', 'bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['·', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 7, {'virt_text': [['XY'], ['·', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['→→'], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! lllll"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(3, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 20, {'virt_text': [['·', 'Error'], ['a\tb', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['long text here'], [' ']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! b"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'bbbbbbbbbbbbbbbbbbb', 'alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 10, {'virt_text': [['é']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 18, {'virt_text': [['é'], ['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['·', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(3, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(3, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta gamma delta epsilon zeta eta theta', '  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['long text here', 'Error'], ['XY', ['Todo', 'Todo']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['a\tb', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 11, {'virt_text': [['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gk"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['→→', 'Todo'], ['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
silent! execute "normal! $"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set list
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
call setline(1, ['  indented line', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['abc', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
silent! execute "normal! gk"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['abc'], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['·', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false, 'hl_group': 'Error', 'end_col': 19})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['x'], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['a\tb', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', '日本語 text ünï with wide', 'tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 6, {'virt_text': [['ZZZZZZ', ['Search', 'Directory']], ['XY', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! g0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', '日本語 text ünï with wide', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 20, {'virt_text': [['·', ['NonText', 'Search']], ['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! g$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'alpha beta gamma delta epsilon zeta eta theta', 'ab cd ef gh'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 3, {'virt_text': [['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['a\tb', ['Comment', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(2, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(3, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['tab	here	x', '  indented line', 'alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 6, {'virt_text': [['ZZZZZZ'], [' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 2, 10, {'virt_text': [['·', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'hl_group': 'Directory', 'end_col': 10})
let g:r = []
normal! gg0
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gg"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', 'x', '  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['·', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(3, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! e"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['→→', ['Visual', 'Todo']], ['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['→→']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['abc']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! $h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['a\tb', ['Visual', 'Directory']]], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['é', 'Directory'], ['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['x', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
silent! execute "normal! A"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ix"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['abc', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['日本語 text ünï with wide', 'alpha beta', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 2, {'virt_text': [['·', 'Directory'], ['·', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['ZZZZZZ', 'NonText'], [' ', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! g$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [[' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Error', 'end_col': 23})
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [[' ', 'Todo'], ['a\tb', ['NonText', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ihello"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'alpha beta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [[' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false, 'hl_group': 'NonText', 'end_col': 6})
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['long text here', 'NonText'], ['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
let g:r = []
normal! gg0
silent! execute "normal! gg"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta', '  indented line', '日本語 text ünï with wide'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['→→']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['é', 'Directory'], ['abc', ['Todo', 'Directory']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['a\tb'], [' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! b"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 22, {'virt_text': [['x', 'Todo'], ['x', ['NonText', 'Todo']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['→→', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 21, {'virt_text': [['x'], ['XY', ['Directory', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', '日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 17, {'virt_text': [['·', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 18, {'virt_text': [['x', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 2l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['é', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! e"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! vl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['é', 'Error'], ['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [[' ', 'Directory'], ['ZZZZZZ', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'right_gravity': v:false, 'hl_group': 'Directory', 'end_col': 10})
let g:r = []
normal! gg0
silent! execute "normal! e"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 36, {'virt_text': [['x'], ['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Error', 'end_col': 40})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [[' '], ['abc', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! v$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta', 'x', 'tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['x'], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['XY', 'Directory'], ['a\tb', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Error', 'end_col': 1})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(3, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! w"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [['ZZZZZZ', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Search', 'end_col': 31})
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['long text here'], ['XY', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 20, {'virt_text': [['abc', 'Directory'], [' ', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['XY'], ['abc', ['Search', 'Directory']]], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 31, {'virt_text': [[' ', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10})
let g:r = []
normal! gg0
call cursor(2, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gk"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['long text here', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false, 'hl_group': 'Directory', 'end_col': 1})
let g:r = []
normal! gg0
silent! execute "normal! A"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['→→'], ['long text here', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Todo', 'end_col': 8})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['a\tb', 'Todo'], ['ZZZZZZ', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! ix"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! A"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['  indented line', 'alpha beta', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['a\tb'], ['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 5, {'virt_text': [['long text here', ['Comment', 'Directory']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['é', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['x', 'aaaaaaaaaaaaaaaaaaaa', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 6, {'virt_text': [['abc', 'Directory'], ['·', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['abc', 'Error'], [' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Visual', 'end_col': 27})
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(3, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! w"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 17, {'virt_text': [['x']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['→→', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['→→', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Error', 'end_col': 13})
let g:r = []
normal! gg0
silent! execute "normal! ihello"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set cul
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['a\tb'], ['ZZZZZZ', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000, 'hl_group': 'NonText', 'end_col': 19})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Search', 'end_col': 16})
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set bri
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '  indented line'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['a\tb', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 13, {'virt_text': [['x'], ['ZZZZZZ', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! g0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['tab	here	x', 'alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['é', 'Visual'], ['abc', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false, 'hl_group': 'Error', 'end_col': 10})
let g:r = []
normal! gg0
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gg"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! v$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['ab cd ef gh'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['a\tb', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [[' '], ['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000, 'hl_group': 'Directory', 'end_col': 2})
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['XY', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'dddddddddddddddddddddddddddddddddddddddd', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 14, {'virt_text': [['é', 'Error'], ['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 2, 2, {'virt_text': [['XY', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['XY', ['Todo', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['long text here', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! 3h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gj"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['tab	here	x', 'aaaaaaaaaaaaaaaaaaaa', 'alpha beta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['·', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 10, {'virt_text': [['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'dddddddddddddddddddddddddddddddddddddddd', 'alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['·', ['Error', 'Search']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 21, {'virt_text': [['x', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! gk"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 26, {'virt_text': [['x', 'NonText'], ['ZZZZZZ', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [[' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 28, {'virt_text': [['→→'], ['x', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '  indented line'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 39, {'virt_text': [['é'], ['ZZZZZZ', ['Error', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 45})
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['XY'], ['·', ['Todo', 'Comment']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>jl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'tab	here	x', '  indented line'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['·', 'Directory'], ['→→', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Error', 'end_col': 10})
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['→→', ['Visual', 'Directory']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'hl_group': 'Error', 'end_col': 5})
let g:r = []
normal! gg0
call cursor(2, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
set list
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['XY', 'Comment'], ['·', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['é', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
silent! execute "normal! 3h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set list
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['→→', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [[' ', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['→→', 'Error'], ['abc', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 14})
let g:r = []
normal! gg0
silent! execute "normal! 2l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gj"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'alpha beta', '  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['abc', 'Directory'], ['abc', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(2, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [[' '], ['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
silent! execute "normal! ihello"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [[' ', ['Todo', 'Comment']], ['é']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['ab cd ef gh'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! G"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 2l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', '日本語 text ünï with wide', 'alpha beta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['long text here'], ['·', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 10})
let g:r = []
normal! gg0
silent! execute "normal! g$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'x', 'bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['é', 'Comment'], ['→→', ['Error', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Directory', 'end_col': 20})
let g:r = []
normal! gg0
silent! execute "normal! gg"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(3, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '日本語 text ünï with wide'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['long text here', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 29, {'virt_text': [['→→'], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! vl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['→→', 'Directory'], ['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
silent! execute "normal! gg"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! $"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! k"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'tab	here	x', '日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 26, {'virt_text': [['ZZZZZZ', ['Comment', 'Visual']], ['→→', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['XY'], [' ', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 19, {'virt_text': [['é', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['a\tb'], ['é', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! 2l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', '  indented line'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [[' ']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['é'], ['é']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10, 'right_gravity': v:false, 'hl_group': 'Todo', 'end_col': 7})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>jlld"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['→→', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set list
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
call setline(1, ['ab cd ef gh'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['long text here']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! ix"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['·', ['Visual', 'Visual']], ['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Directory', 'end_col': 21})
call nvim_buf_set_extmark(0, ns, 0, 30, {'virt_text': [['long text here', 'Visual'], ['abc', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! b"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! $"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set list
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 39, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10, 'right_gravity': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! ix"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'alpha beta', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 27, {'virt_text': [['→→'], ['ZZZZZZ', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['·', 'NonText'], ['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 17, {'virt_text': [['·'], ['abc']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['x', 'bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 15, {'virt_text': [['ZZZZZZ'], ['long text here', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 19, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['·', ['NonText', 'Search']]], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>jlld"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! b"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', '日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['ZZZZZZ', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['·', ['Todo', 'Error']], ['·', ['NonText', 'Todo']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 2, 5, {'virt_text': [['XY'], ['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
silent! execute "normal! e"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 39, {'virt_text': [['x', 'Comment'], ['abc', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 2, 20, {'virt_text': [['abc', 'Visual'], ['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'hl_group': 'Comment', 'end_col': 26})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [[' ', ['NonText', 'NonText']], ['ZZZZZZ', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(2, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ', 'Comment'], ['x', ['Error', 'Error']]], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [[' ', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'hl_group': 'Directory', 'end_col': 9})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['→→', ['Comment', 'Search']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['é'], ['x', ['Todo', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000, 'hl_group': 'NonText', 'end_col': 1})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['XY'], ['·', ['Todo', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! e"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! $"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', '日本語 text ünï with wide', 'ab cd ef gh'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 3, {'virt_text': [['ZZZZZZ', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [[' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! g$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! b"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'x', 'tab	here	x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['XY', ['Comment', 'Error']], ['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 10, {'virt_text': [['→→', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! ^"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(3, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x', 'ab cd ef gh'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 11, {'virt_text': [['abc', 'Visual'], ['abc', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'aaaaaaaaaaaaaaaaaaaa', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 18, {'virt_text': [['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['abc', 'Search'], ['long text here', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! lllll"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['tab	here	x', 'alpha beta', 'bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false, 'hl_group': 'Directory', 'end_col': 0})
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'ab cd ef gh'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['ZZZZZZ', 'Error'], ['é']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [[' ', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! 2l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['x', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'NonText', 'end_col': 10})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['ZZZZZZ', 'Comment'], ['x', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['XY'], ['a\tb', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! A"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [[' ', 'NonText'], ['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['→→', 'Comment'], ['abc', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
let g:r = []
normal! gg0
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['XY', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set lbr
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'ab cd ef gh', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['long text here', 'Todo'], ['abc', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 2, 31, {'virt_text': [['x', 'Directory'], ['XY', ['Comment', 'Search']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
let g:r = []
normal! gg0
call cursor(2, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['XY', 'NonText'], ['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Error', 'end_col': 10})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['long text here', 'Directory'], ['a\tb', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 44, {'virt_text': [['x', ['Comment', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! b"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gg"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['  indented line', 'aaaaaaaaaaaaaaaaaaaa', 'bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['abc', ['Search', 'Todo']], ['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'hl_group': 'Error', 'end_col': 15})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['ZZZZZZ'], ['long text here']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! k"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 21, {'virt_text': [[' ', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 24, {'virt_text': [[' ', 'Comment'], [' ', ['Todo', 'Search']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 13})
let g:r = []
normal! gg0
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 19, {'virt_text': [['é', 'Visual'], ['·', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['ZZZZZZ', ['Error', 'Error']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 2, 15, {'virt_text': [['·', 'NonText'], ['→→', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! v$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'tab	here	x', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['XY', 'Search'], ['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(2, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'tab	here	x', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'right_gravity': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! lllll"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['  indented line'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['é', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10})
let g:r = []
normal! gg0
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set list
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['long text here', 'Error'], [' ', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['abc', 'Comment'], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['abc', 'Comment'], ['long text here', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 15})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gk"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['é', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
silent! execute "normal! ^"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 22, {'virt_text': [['→→', 'Error'], ['XY', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['a\tb', 'Error'], ['long text here']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 18, {'virt_text': [['→→', 'NonText'], ['→→', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['x', 'Search'], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'hl_group': 'Comment', 'end_col': 10})
let g:r = []
normal! gg0
call cursor(2, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', '日本語 text ünï with wide', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 18, {'virt_text': [['ZZZZZZ'], [' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['a\tb', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['abc', ['Directory', 'Error']]], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['a\tb', ['Search', 'Error']], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! lllll"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
set cul
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['a\tb', 'Comment'], ['a\tb', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set cul
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['→→', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! e"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'aaaaaaaaaaaaaaaaaaaa', 'ab cd ef gh'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['a\tb', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 2, 6, {'virt_text': [['x', ['NonText', 'Todo']], ['long text here', ['Todo', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['tab	here	x', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['→→'], ['long text here', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [[' ', ['Error', 'Error']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 18, {'virt_text': [['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Error', 'end_col': 18})
let g:r = []
normal! gg0
call cursor(2, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['tab	here	x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['a\tb'], ['a\tb', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10})
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['  indented line', 'dddddddddddddddddddddddddddddddddddddddd', 'tab	here	x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['long text here', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['abc'], ['·', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
call cursor(2, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! g$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', 'dddddddddddddddddddddddddddddddddddddddd', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 28, {'virt_text': [['ZZZZZZ', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['ZZZZZZ', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000, 'right_gravity': v:false, 'hl_group': 'Visual', 'end_col': 30})
call nvim_buf_set_extmark(0, ns, 2, 30, {'virt_text': [['abc'], ['é']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'ab cd ef gh', 'x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['XY', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! k"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! e"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['a\tb', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 23, {'virt_text': [['·', ['Directory', 'Search']], ['a\tb', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', '  indented line', 'tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 24, {'virt_text': [['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['long text here'], ['→→', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 13})
let g:r = []
normal! gg0
silent! execute "normal! g0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set cul
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
silent! execute "normal! g0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['·', ['Error', 'Todo']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Error', 'end_col': 28})
let g:r = []
normal! gg0
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'ab cd ef gh', 'aaaaaaaaaaaaaaaaaaaa'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 10, {'virt_text': [['ZZZZZZ', ['Todo', 'Todo']], ['ZZZZZZ', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['abc', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['·', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['long text here', ['NonText', 'Visual']], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['ZZZZZZ', 'Visual'], ['long text here', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! gk"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '  indented line', '日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['é', 'Todo'], ['a\tb', ['Todo', 'Comment']]], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000, 'right_gravity': v:false, 'hl_group': 'Visual', 'end_col': 6})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['abc', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000, 'right_gravity': v:false, 'hl_group': 'NonText', 'end_col': 14})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['日本語 text ünï with wide', 'x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 21, {'virt_text': [['a\tb'], ['XY', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', '  indented line'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['a\tb', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10})
let g:r = []
normal! gg0
call cursor(2, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000, 'hl_group': 'Error', 'end_col': 1})
call nvim_buf_set_extmark(0, ns, 1, 30, {'virt_text': [['→→', 'Search'], ['→→', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 38})
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 23})
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! b"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['XY', 'Search'], ['·', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>jl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! v$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['→→', ['Directory', 'Error']], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['a\tb'], [' ']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['a\tb', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>jl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['XY'], ['é', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['→→'], ['XY', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
silent! execute "normal! ^"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', '日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['XY', 'Comment'], ['→→', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['long text here', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['x', ['Comment', 'Comment']]], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! g$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! g$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['x', ['Error', 'Visual']], ['ZZZZZZ', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 23, {'virt_text': [['é', 'Comment'], ['a\tb', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ^"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['tab	here	x', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['·', ['Comment', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
let g:r = []
normal! gg0
silent! execute "normal! ^"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['XY', ['Directory', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 23, {'virt_text': [['x'], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['→→', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['ZZZZZZ', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(2, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! A"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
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
call setline(1, ['  indented line', '日本語 text ünï with wide', 'ab cd ef gh'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['XY', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 18, {'virt_text': [[' ', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! 3h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(3, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! A"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['é', 'NonText'], ['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! 2l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '日本語 text ünï with wide'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['x', 'Todo'], ['→→', ['Visual', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['é', 'NonText'], [' ', ['NonText', 'Search']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 14, {'virt_text': [['ZZZZZZ', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000, 'hl_group': 'Directory', 'end_col': 17})
let g:r = []
normal! gg0
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'alpha beta', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! lllll"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 3h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gk"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'dddddddddddddddddddddddddddddddddddddddd', 'ab cd ef gh'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 9, {'virt_text': [['é'], ['abc', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 38, {'virt_text': [['long text here', ['Comment', 'Directory']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['é', ['Todo', 'Search']], ['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['é', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['x', 'Search'], ['x', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! gg"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'ab cd ef gh'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['XY']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['ZZZZZZ', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Todo', 'end_col': 7})
let g:r = []
normal! gg0
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 19, {'virt_text': [['·', 'Error'], ['x', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 15, {'virt_text': [[' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(2, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set list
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
call setline(1, ['tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['→→', 'Todo'], ['abc', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['→→', 'NonText'], ['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10})
let g:r = []
normal! gg0
silent! execute "normal! ^"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 32, {'virt_text': [['→→', ['Visual', 'Todo']], ['long text here', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['long text here'], ['XY', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['long text here']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['→→'], ['long text here', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 15, {'virt_text': [['abc', 'Search'], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! lllll"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', '  indented line', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['·'], ['XY', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! $"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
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
call setline(1, ['x', 'alpha beta gamma delta epsilon zeta eta theta', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'NonText', 'end_col': 1})
let g:r = []
normal! gg0
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['→→'], ['long text here', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '  indented line'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 4, {'virt_text': [['·', 'Todo'], ['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 42, {'virt_text': [['→→'], ['·', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
silent! execute "normal! l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 2l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 19, {'virt_text': [['long text here', 'Error'], ['abc', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['a\tb', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 32, {'virt_text': [['é']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['long text here'], ['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Search', 'end_col': 16})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['ZZZZZZ', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gg"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'x', '  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['abc', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 12, {'virt_text': [['XY', 'Comment'], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [[' '], ['→→', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 40, {'virt_text': [['long text here', 'Comment'], [' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['long text here', 'Search'], ['ZZZZZZ', ['Directory', 'Comment']]], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['long text here', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', 'dddddddddddddddddddddddddddddddddddddddd', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['é'], [' ', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['long text here', ['Visual', 'Comment']], ['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! gk"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'x', '日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 15, {'virt_text': [['x', 'NonText'], ['ZZZZZZ', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>jl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'dddddddddddddddddddddddddddddddddddddddd', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 19, {'virt_text': [['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 4096})
call nvim_buf_set_extmark(0, ns, 1, 40, {'virt_text': [['·', 'Directory'], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 12, {'virt_text': [['x'], ['·', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['ab cd ef gh'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [[' ', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['é', 'Comment'], ['→→', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['·', ['NonText', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'alpha beta', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 7, {'virt_text': [['long text here', 'Search'], ['abc']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 21, {'virt_text': [['é', ['NonText', 'Todo']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 22, {'virt_text': [['·', 'Directory'], ['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 28, {'virt_text': [['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', '日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 17, {'virt_text': [['a\tb', 'Todo'], ['é', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 2, 15, {'virt_text': [['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['XY', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(3, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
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
call setline(1, ['  indented line', 'ab cd ef gh'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 6, {'virt_text': [['abc', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false, 'hl_group': 'Error', 'end_col': 7})
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['ZZZZZZ', 'Todo'], ['·', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['long text here', ['Visual', 'Search']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
silent! execute "normal! g$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 44, {'virt_text': [['é', 'Visual'], ['·', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'alpha beta gamma delta epsilon zeta eta theta', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 41, {'virt_text': [['abc', 'Todo'], ['a\tb', ['Search', 'Comment']]], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['·', 'Error'], [' ']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 3h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', '日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 2, {'virt_text': [['→→', ['Comment', 'Todo']], ['é', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 5000})
let g:r = []
normal! gg0
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['XY', ['Visual', 'Error']], ['é', ['Todo', 'Search']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['é', 'Directory'], [' ', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10})
let g:r = []
normal! gg0
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'ab cd ef gh'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['→→', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', 'ab cd ef gh', 'alpha beta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['a\tb', 'Search'], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['·', 'Search'], ['long text here', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! g$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['XY', ['Directory', 'Comment']]], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! e"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! lllll"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 3h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'alpha beta gamma delta epsilon zeta eta theta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['x', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 27, {'virt_text': [['·'], ['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['long text here', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(2, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['x'], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [[' ', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 16, {'virt_text': [['→→', ['Search', 'Error']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Directory', 'end_col': 16})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['ZZZZZZ', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['é', 'Todo'], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! b"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['XY', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [[' '], ['x', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'hl_group': 'Error', 'end_col': 18})
let g:r = []
normal! gg0
silent! execute "normal! G"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', '日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['XY', 'NonText'], ['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['XY'], ['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'right_gravity': v:false, 'hl_group': 'Todo', 'end_col': 28})
let g:r = []
normal! gg0
silent! execute "normal! gk"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'aaaaaaaaaaaaaaaaaaaa', 'ab cd ef gh'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [[' '], ['a\tb', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 40, {'virt_text': [['é'], ['ZZZZZZ', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 20, {'virt_text': [['a\tb', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 23, {'virt_text': [['→→', ['Comment', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 39, {'virt_text': [['XY']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['XY', ['NonText', 'Search']], ['XY', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 11, {'virt_text': [['·', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['long text here', 'NonText'], ['x', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 1, 40, {'virt_text': [['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10, 'right_gravity': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! lllll"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa', 'alpha beta gamma delta epsilon zeta eta theta', 'dddddddddddddddddddddddddddddddddddddddd'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 30, {'virt_text': [['·'], ['long text here']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['ab cd ef gh', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['abc'], ['abc', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Search', 'end_col': 1})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [[' ']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['·', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['é'], ['ZZZZZZ', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
silent! execute "normal! G"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'aaaaaaaaaaaaaaaaaaaa', 'x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 1, {'virt_text': [['abc', 'Error'], ['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 2, {'virt_text': [['ZZZZZZ', ['Error', 'Todo']]], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(2, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'alpha beta'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 5, {'virt_text': [['abc', 'Error'], ['abc', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 28, {'virt_text': [['XY', 'Search'], ['ZZZZZZ', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 13, {'virt_text': [['·', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>jlld"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 20, {'virt_text': [['long text here', ['Error', 'Todo']]], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['x'], ['a\tb', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Error', 'end_col': 8})
let g:r = []
normal! gg0
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ~"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 11, {'virt_text': [['→→', 'Todo'], ['long text here']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'alpha beta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [[' '], ['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['XY'], ['long text here', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
let g:r = []
normal! gg0
call cursor(2, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>jlld"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', '  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['XY', 'Search']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Search', 'end_col': 3})
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['XY', 'NonText'], ['→→', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
silent! execute "normal! G"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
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
call setline(1, ['alpha beta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['x'], ['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 2l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['ab cd ef gh', 'aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [[' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
let g:r = []
normal! gg0
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['ab cd ef gh', 'alpha beta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['a\tb'], ['a\tb', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! g0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['·', 'Todo'], ['ZZZZZZ', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Search', 'end_col': 29})
call nvim_buf_set_extmark(0, ns, 0, 29, {'virt_text': [['é'], ['a\tb', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>$j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['é', 'Comment'], ['a\tb', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
call cursor(2, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 18, {'virt_text': [['x', 'Error'], ['XY']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['abc'], ['ZZZZZZ', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! A"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['·']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 22, {'virt_text': [['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['XY', ['NonText', 'Error']], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false, 'hl_group': 'Comment', 'end_col': 38})
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'alpha beta gamma delta epsilon zeta eta theta', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 17, {'virt_text': [['→→', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['long text here', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>jlld"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['ab cd ef gh', 'bbbbbbbbbbbbbbbbbbb', 'alpha beta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 10, {'virt_text': [['XY', ['Comment', 'NonText']], ['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000})
let g:r = []
normal! gg0
silent! execute "normal! 2l"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', '日本語 text ünï with wide'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 1, 29, {'virt_text': [['a\tb', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(2, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['日本語 text ünï with wide', '  indented line'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['long text here', 'NonText'], ['a\tb', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 1, 14, {'virt_text': [['long text here'], ['abc', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! r!"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! v$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! g0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['é']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['x']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['long text here']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['XY', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 3, {'virt_text': [['→→', 'Visual'], ['é', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! 0"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ix"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', '日本語 text ünï with wide', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['é', 'Directory'], ['ZZZZZZ', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! gj"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 4)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(3, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['tab	here	x'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['XY'], ['long text here', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['é', ['Todo', 'Error']]], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! k"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gg"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta', 'tab	here	x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['a\tb', ['Error', 'NonText']]], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 9, {'virt_text': [['→→', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['a\tb'], ['long text here']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
call cursor(2, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ihello"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta', 'aaaaaaaaaaaaaaaaaaaa', '  indented line'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 4, {'virt_text': [['·', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['a\tb']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000, 'hl_group': 'NonText', 'end_col': 5})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(3, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! vl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['  indented line'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['→→']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [['·', 'Todo'], ['abc', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['·', 'Search'], [' ']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 9)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! b"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set list
set cul
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['tab	here	x', 'dddddddddddddddddddddddddddddddddddddddd', '  indented line'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['→→', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [[' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! $h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(2, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [[' ', 'Comment'], ['·', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 10})
call nvim_buf_set_extmark(0, ns, 0, 9, {'virt_text': [['x', 'Comment'], ['x', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096, 'right_gravity': v:false, 'hl_group': 'Todo', 'end_col': 9})
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['é', ['NonText', 'Visual']], ['long text here', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gg"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! e"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['ab cd ef gh', '  indented line', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['·', ['Todo', 'Search']], ['→→', 'NonText']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 2, 5, {'virt_text': [['·', ['Directory', 'Error']]], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(2, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ix"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set bri
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['日本語 text ünï with wide', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 37, {'virt_text': [['abc']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096})
let g:r = []
normal! gg0
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 3h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['ab cd ef gh', 'alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['long text here', ['Search', 'Visual']], ['ZZZZZZ', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['ZZZZZZ'], ['x', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
silent! execute "normal! j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gk"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! w"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['x', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 10, {'virt_text': [['XY']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 0, 1, {'virt_text': [['long text here', ['NonText', 'Search']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 0, {'virt_text': [['·', 'Directory']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb', 'x', 'tab	here	x'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 3, {'virt_text': [['ZZZZZZ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 1, 1, {'virt_text': [['x'], ['x']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 2, 2, {'virt_text': [['ZZZZZZ'], [' ']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['dddddddddddddddddddddddddddddddddddddddd', '日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 2, 2, {'virt_text': [['x'], ['x', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 4096})
let g:r = []
normal! gg0
silent! execute "normal! h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(3, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! j"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nu
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['  indented line', 'tab	here	x', 'x'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 1, 3, {'virt_text': [['long text here'], ['→→', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 1, 7, {'virt_text': [['abc', ['Comment', 'Comment']], ['long text here', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Comment', 'end_col': 9})
call nvim_buf_set_extmark(0, ns, 2, 0, {'virt_text': [['é'], ['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false, 'hl_group': 'Comment', 'end_col': 1})
let g:r = []
normal! gg0
call cursor(2, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set list
set cul
set lbr
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 24, {'virt_text': [['XY'], ['·']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 14, {'virt_text': [[' ', 'NonText'], ['ZZZZZZ', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! w"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 3h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gj"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['x', 'Todo'], ['x']], 'virt_text_pos': 'inline', 'strict': v:false, 'right_gravity': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
silent! execute "normal! ^"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! g$"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set nowrap
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 30
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 8, {'virt_text': [['·', ['Comment', 'Search']], [' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'priority': 4096, 'right_gravity': v:false})
let g:r = []
normal! gg0
call cursor(1, 20)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 3)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta'])
vsplit
vertical resize 40
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['x', 'Error'], ['·']], 'virt_text_pos': 'inline', 'strict': v:false})
call matchadd('Search', 'a')
let g:r = []
normal! gg0
call cursor(1, 15)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! gm"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 2)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['bbbbbbbbbbbbbbbbbbb'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [[' ']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'right_gravity': v:false})
call nvim_buf_set_extmark(0, ns, 0, 7, {'virt_text': [['→→', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_group': 'Visual', 'end_col': 19})
call nvim_buf_set_extmark(0, ns, 0, 17, {'virt_text': [[' ', ['Visual', 'Comment']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
let g:r = []
normal! gg0
silent! execute "normal! xp"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! I"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! 3h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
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
call setline(1, ['ab cd ef gh', '  indented line', 'dddddddddddddddddddddddddddddddddddddddd'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 6, {'virt_text': [['ZZZZZZ', 'Todo']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine'})
call nvim_buf_set_extmark(0, ns, 0, 10, {'virt_text': [['x', 'Todo'], ['→→', 'Comment']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
call nvim_buf_set_extmark(0, ns, 1, 8, {'virt_text': [['·', 'Visual']], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'combine', 'right_gravity': v:false})
let g:r = []
normal! gg0
silent! execute "normal! $h"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! ^"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['alpha beta gamma delta epsilon zeta eta theta'])
vsplit
vertical resize 12
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 21, {'virt_text': [['XY', 'Visual'], ['→→', ['NonText', 'Error']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace', 'right_gravity': v:false, 'hl_group': 'NonText', 'end_col': 26})
call nvim_buf_set_extmark(0, ns, 0, 12, {'virt_text': [['→→', ['Error', 'Visual']], ['→→']], 'virt_text_pos': 'inline', 'strict': v:false})
let g:r = []
normal! gg0
silent! execute "normal! A"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 6)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
call cursor(1, 1)
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
"---
set nonu noru nosc nosmd
set cul
set sbr=>>
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Where() abort
  let sp = screenpos(win_getid(), line('.'), col('.'))
  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]
endfunction
call setline(1, ['aaaaaaaaaaaaaaaaaaaa'])
vsplit
vertical resize 20
let ns = nvim_create_namespace('t')
call nvim_buf_set_extmark(0, ns, 0, 4, {'virt_text': [['x'], ['x', 'Error']], 'virt_text_pos': 'inline', 'strict': v:false})
call nvim_buf_set_extmark(0, ns, 0, 5, {'virt_text': [['x', ['Directory', 'Visual']]], 'virt_text_pos': 'inline', 'strict': v:false, 'hl_mode': 'replace'})
call nvim_buf_set_extmark(0, ns, 0, 2, {'virt_text': [['é']], 'virt_text_pos': 'inline', 'strict': v:false, 'priority': 5000})
let g:r = []
normal! gg0
silent! execute "normal! \<C-v>jlld"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
silent! execute "normal! \<C-v>jl"
redraw!
call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])
silent! execute "normal! \<Esc>"
redraw!
let g:d = Win()
echo g:r
echo g:d
