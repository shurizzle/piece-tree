set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'border':'single'})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'border':'single'})
let g:ev = []
call L(win_getid(), Wins())
call X("call nvim_win_set_config(g:w0, {'hide':1})")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('quit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('9wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call setline(1, 'changed')")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'noautocmd':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'width':3,'height':2,'win':1000})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':'x','col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'cursor','row':1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'vertical':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, 3)")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':[3]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','row':1,'col':2,'width':3,'height':2,'win':99})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'cursor','row':1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':0,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'vertical':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win('x', 0, {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'cursor','row':1,'col':40,'width':6,'height':2,'zindex':1})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'col':3})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'row':3})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'title':''})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'height':4})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':0,'width':1,'height':5,'border':'single','footer':'x','footer_pos':'left'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':40,'width':85,'height':8,'anchor':'NW','border':'double','title':[['日本','Error']],'footer':'a very long title that does not fit','footer_pos':'left','style':'minimal'})
let g:w2 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':10,'width':20,'height':30,'anchor':'SW','border':'solid','footer':'x','footer_pos':'right','style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'win','row':1,'col':79,'width':1,'height':1,'anchor':'SW','border':'double'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
split
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'none','title':'t','title_pos':'right'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'zindex':'a'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'footer_pos':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':[3]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win('x', 0, {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[1]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':[3]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['ab']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1.5,'col':2.7,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 1, {'relative':'editor','row':0,'col':0,'width':1,'height':1})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'border':'single'})
let g:ev = []
call L(win_getid(), Wins())
call X('3wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(1000, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call nvim_win_set_config(g:w0, {'hide':1})")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':18,'col':70,'width':1,'height':30,'border':'none'})
silent call feedkeys("\<C-E>uzt", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':'t'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['ab']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[[]]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'none','title':'t','title_pos':'right'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':'MINIMAL'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','row':1,'col':2,'width':3,'height':2,'win':99})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 'x', {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd W')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('$close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd b')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('bnext')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w1, 1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'vertical':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[['x','Search'],'y']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['ab']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1.5,'col':2.7,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':[3]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 'x', {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':18,'col':10,'width':3,'height':2})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'cursor','row':30,'col':70,'width':1,'height':1,'anchor':'NW','border':[['*','Search'],'~'],'focusable':0})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':10,'col':10,'width':85,'height':2,'border':[['*','Search'],'~']})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'editor','row':2,'col':0,'width':85,'height':5,'zindex':50})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':30,'col':90,'width':3,'height':30})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'focusable':0})
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd W')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('vsplit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('9wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only!')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call setline(1, 'changed')")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('split')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'hide':1})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'hide':1})
let g:w2 = nvim_open_win(0, 1, {'relative':'editor','row':9,'col':26,'width':10,'height':3,'border':'single'})
let g:ev = []
call L(win_getid(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('edit #')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w1, 1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd x')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':21,'col':-3,'width':1,'height':8,'anchor':'SE','style':'minimal'})
let g:w1 = nvim_open_win(0, 1, {'relative':'win','row':1,'col':3,'width':1,'height':8,'border':['','','','|'],'footer':[['日本','Error']],'footer_pos':'right','zindex':60})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':5,'col':3,'width':3,'height':1,'border':'solid','footer':[['日本','Error']]})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'border':'single'})
let g:w1 = nvim_open_win(0, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'border':'single'})
let g:ev = []
call L(win_getid(), Wins())
call X('2close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call setline(1, 'changed')")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('$close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('vsplit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':3,'width':40,'height':1,'anchor':'NW','border':'bold','style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':30,'col':1,'width':1,'height':1,'border':['','=','',''],'zindex':40,'style':'minimal'})
let g:w1 = nvim_open_win(0, 0, {'relative':'cursor','row':0,'col':3,'width':40,'height':5,'anchor':'NW','border':'solid','title':[['Ti','Search'],['tle']],'title_pos':'center','style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('hide')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('split')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w1, 1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'win','row':5,'col':3,'width':1,'height':3,'anchor':'NW','fixed':1})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':79,'width':20,'height':2,'border':'bold','zindex':1,'fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':10,'col':40,'width':6,'height':8,'border':'bold','fixed':1})
let g:w1 = nvim_open_win(0, 1, {'relative':'win','row':2,'col':79,'width':10,'height':2,'border':['+','-','+','|'],'footer':[['日本','Error']],'footer_pos':'right','zindex':60})
let g:w2 = nvim_open_win(g:fb, 1, {'relative':'cursor','row':10,'col':40,'width':1,'height':1,'border':['','=','',''],'title':'Title','title_pos':'right','fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':0,'col':-3,'width':1,'height':30,'border':'single','style':'minimal'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':''})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'height':4})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'style':'minimal'})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':['x',['y','Search']]})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = nvim_open_win(0, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'hide':1})
let g:ev = []
call L(win_getid(), Wins())
call X('call nvim_win_hide(0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('vsplit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('buffer 1')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':-3,'width':40,'height':2,'style':'minimal','fixed':1})
silent call feedkeys("ihello\<Esc>GddA more\<Esc>", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call T("nvim_open_win(0, 0, {'external':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[1]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':'foo'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'laststatus','row':-1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['','a']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':-1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(99, 0, {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'win','row':5,'col':90,'width':10,'height':30,'anchor':'NE','border':'solid','title':[['日本','Error']],'title_pos':'center','footer':'a very long title that does not fit','footer_pos':'right'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'cursor','row':0,'col':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'external':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'mouse':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'width':-3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'bad'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'laststatus','row':-1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'single','title':'t','title_pos':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['','a']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1.5,'col':2.7,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 1, {'relative':'editor','row':0,'col':0,'width':1,'height':1})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'win','row':-2,'col':40,'width':10,'height':3,'anchor':'NE','border':'none','title':'a very long title that does not fit'})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'anchor':'NE','relative':'editor','row':2,'col':20})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':['x',['y','Search']]})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'cursor','row':0,'col':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':-3,'width':6,'height':8,'anchor':'NW','border':'rounded','zindex':250,'focusable':0})
silent call feedkeys("\<C-E>A more\<Esc>o\<CR>\<CR>\<CR>new\<Esc>", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(0, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'border':'single'})
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call win_gotoid(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('vsplit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd x')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[1]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'EDITOR','row':1,'col':2,'width':3,'height':2,'anchor':'se'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':'x','col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'solid','title':[['a','Search'],['b']],'footer':'ft','footer_pos':'center'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'row':1,'col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 'x', {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'win','row':21,'col':-3,'width':6,'height':3})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'foo','row':1,'col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':0,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['','a']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':-1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, [], {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':-2,'col':-3,'width':10,'height':3,'border':'bold'})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':21,'col':-3,'width':85,'height':8,'border':['','','','|'],'zindex':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'border':'single'})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'border':'single'})
let g:ev = []
call L(win_getid(), Wins())
call X("call setline(1, 'changed')")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('quit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('buffer 1')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only!')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['','a']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'footer_pos':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'width':3,'height':2,'win':1000})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'EDITOR','row':1,'col':2,'width':3,'height':2,'anchor':'se'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'vertical':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, 3)")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(0, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'editor','row':9,'col':26,'width':10,'height':3,'hide':1})
let g:ev = []
call L(win_getid(), Wins())
call X('call nvim_win_hide(0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(1000, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd o')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('3wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('edit #')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':21,'col':90,'width':40,'height':1})
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'border':'none'})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'width':-3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'row':3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'title':''})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':79,'width':40,'height':1,'anchor':'SW','border':['','=','',''],'title':'x','title_pos':'center','style':'minimal'})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'border':3})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'title':'yy'})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'win':1000})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'width':5})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':2,'col':79,'width':10,'height':3,'border':['','=','',''],'title':[['Ti','Search'],['tle']],'title_pos':'center','fixed':1})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':10,'col':90,'width':1,'height':8,'anchor':'SW','border':['','','','|'],'zindex':150})
let g:w2 = nvim_open_win(0, 1, {'relative':'cursor','row':5,'col':-3,'width':40,'height':30,'border':'double','footer':'a very long title that does not fit','zindex':60})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'cursor','row':-2,'col':-3,'width':20,'height':1,'border':'rounded','title':'x','title_pos':'center','zindex':1})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'anchor':'SE'})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':'shadow'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'border':3})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'editor','row':4,'col':6})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'win','row':30,'col':0,'width':3,'height':8,'anchor':'SE','border':'single','title':'Title','title_pos':'center','footer':[['Ti','Search'],['tle']],'style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'win','row':21,'col':79,'width':1,'height':8,'anchor':'SW','border':['+','-','+','|'],'zindex':1})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':10,'width':1,'height':5,'anchor':'SE','style':'minimal'})
let g:w2 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':70,'width':85,'height':8,'border':['','','','|'],'title':'x','title_pos':'right','style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'hide':1})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd o')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('quit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('vsplit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('$close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':30,'col':10,'width':3,'height':3,'border':['a','b','c','d','e','f','g','h'],'footer':[['Ti','Search'],['tle']],'footer_pos':'right','zindex':250})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'footer':'f','footer_pos':'right'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':'yy'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'height':4})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'relative':'win','row':1,'col':1})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':10,'col':1,'width':40,'height':30,'anchor':'NE','border':['a','b','c','d','e','f','g','h'],'title':'x','title_pos':'center'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':40,'width':3,'height':30,'border':'shadow','focusable':0})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'win','row':1,'col':3,'width':6,'height':2,'anchor':'SW','border':['a','b','c','d','e','f','g','h'],'footer':'a very long title that does not fit','fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'shadow'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'focusable':'a'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'vertical':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'bad'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'zindex':0})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'focusable':0,'mouse':1,'hide':1,'fixed':1,'zindex':7})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 1, {'relative':'editor','row':0,'col':0,'width':1,'height':1})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'focusable':0})
let g:w2 = nvim_open_win(0, 1, {'relative':'editor','row':9,'col':26,'width':10,'height':3,'hide':1})
let g:ev = []
call L(win_getid(), Wins())
call X('bnext')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w1, 1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('hide')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':0,'col':90,'width':85,'height':5,'border':['a','b','c','d','e','f','g','h'],'footer':'a very long title that does not fit','footer_pos':'left','style':'minimal'})
silent call feedkeys("zto\<CR>\<CR>\<CR>new\<Esc>G", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':2,'col':90,'width':40,'height':30,'border':['','','','|'],'title':'a very long title that does not fit','title_pos':'right'})
silent call feedkeys("uztggyyp", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'hide':1})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('call win_gotoid(g:w1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('3wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('$close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':18,'col':10,'width':1,'height':2,'border':[['*','Search'],'~']})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':3,'width':85,'height':8,'border':'shadow','title':'Title','title_pos':'right'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'mouse':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':''})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'anchor':'NE','relative':'editor','row':2,'col':20})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'win','win':-1,'row':0,'col':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'noautocmd':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'EDITOR','row':1,'col':2,'width':3,'height':2,'anchor':'se'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':-1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'footer_pos':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'foo','row':1,'col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[1]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, 3)")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'win','row':1,'col':79,'width':6,'height':3,'border':['+','-','+','|']})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'win','row':2,'col':10,'width':85,'height':3,'border':'shadow','title':[['Ti','Search'],['tle']],'title_pos':'center','footer':[['Ti','Search'],['tle']],'footer_pos':'center','focusable':0,'fixed':1})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'cursor','row':0,'col':40,'width':40,'height':30,'anchor':'NE','border':['+','-','+','|']})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'focusable':0})
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd o')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('hide')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('enew')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('vsplit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'cursor','row':10,'col':0,'width':10,'height':1,'anchor':'NW','border':'bold','title':[['Ti','Search'],['tle']],'title_pos':'right','zindex':250,'fixed':1})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':10,'col':40,'width':85,'height':30,'border':[['*','Search'],'~'],'title':[['日本','Error']],'title_pos':'center'})
let g:w2 = nvim_open_win(0, 1, {'relative':'cursor','row':-2,'col':79,'width':20,'height':5,'anchor':'NW','border':'shadow','style':'minimal','focusable':0})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':10,'col':10,'width':3,'height':8,'anchor':'SE','zindex':60,'fixed':1})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'focusable':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'style':'minimal'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'relative':'win','row':1,'col':1})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':-2,'col':90,'width':3,'height':30,'anchor':'SW','border':['a','b','c','d','e','f','g','h'],'title':[['日本','Error']],'title_pos':'left'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':2,'col':79,'width':85,'height':5,'anchor':'SW','border':'bold'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':10,'col':3,'width':3,'height':2,'anchor':'SW','border':'double'})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'noautocmd':0})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'win','win':-1,'row':0,'col':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'win':1000})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'cursor','row':30,'col':3,'width':6,'height':1,'anchor':'SW','border':'double','title':[['日本','Error']],'title_pos':'right'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':-3,'width':6,'height':5,'border':'single','footer':'x','footer_pos':'left','zindex':60})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'cursor','row':0,'col':3,'width':1,'height':1,'border':'rounded','footer':[['Ti','Search'],['tle']],'footer_pos':'right','zindex':40,'fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':10,'col':40,'width':3,'height':3,'border':['','','','|'],'title':'x','footer':'Title','footer_pos':'left','fixed':1})
silent call feedkeys("GjjjGdd", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title_pos':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'solid','title':[['a','Search'],['b']],'footer':'ft','footer_pos':'center'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'single','footer':'t','footer_pos':'mid'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'shadow'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'none','title':'t','title_pos':'right'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'external':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 'x', {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'cursor','row':0,'col':0,'width':20,'height':2,'anchor':'SE','border':['a','b','c','d','e','f','g','h'],'title':'x','title_pos':'center'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'hide':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'win','row':1,'col':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'focusable':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':2,'col':3,'width':6,'height':3,'anchor':'NW','style':'minimal','focusable':0})
silent call feedkeys("uA more\<Esc>ihello\<Esc>", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'win','row':5,'col':90,'width':10,'height':30,'border':'rounded','title':[['Ti','Search'],['tle']],'title_pos':'center','focusable':0})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'anchor':'NE','relative':'editor','row':2,'col':20})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'height':4})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'title':''})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'style':'minimal'})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'cursor','row':0,'col':-3,'width':40,'height':5,'border':['','=','',''],'zindex':60})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('quit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd b')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd t')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w1, 1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'cursor','row':0,'col':79,'width':3,'height':5,'anchor':'NE','border':'none','title':[['Ti','Search'],['tle']],'title_pos':'right','zindex':60})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':2,'col':1,'width':6,'height':1,'border':'double','footer':'a very long title that does not fit','footer_pos':'right','zindex':250,'fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':18,'col':40,'width':40,'height':8,'anchor':'NE','border':'single','footer':'x','footer_pos':'right','zindex':50,'style':'minimal'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':1,'width':40,'height':2,'border':'solid','zindex':1})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'win','row':2,'col':-3,'width':1,'height':1,'anchor':'SE','border':'double','footer':[['Ti','Search'],['tle']]})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':10,'col':0,'width':40,'height':8,'anchor':'SE','border':'solid','title':'a very long title that does not fit','title_pos':'right'})
let g:w1 = nvim_open_win(0, 1, {'relative':'win','row':5,'col':1,'width':85,'height':3,'anchor':'NW','border':['a','b','c','d','e','f','g','h']})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':'xx'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'single','title':'t','title_pos':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'zindex':'a'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'shadow'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[[1]]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':[]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win('x', 0, {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':21,'col':10,'width':20,'height':8,'anchor':'SW','border':'single','footer':'Title','zindex':250})
silent call feedkeys("xo\<CR>\<CR>\<CR>new\<Esc>\<C-D>", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'win','row':-2,'col':-3,'width':20,'height':1,'border':'none','title':[['日本','Error']],'footer':'a very long title that does not fit','footer_pos':'left'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':30,'col':3,'width':20,'height':1,'border':'none','zindex':150})
silent call feedkeys("o\<CR>\<CR>\<CR>new\<Esc>Gdd\<C-E>", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'win','row':1,'col':90,'width':6,'height':8,'border':['','','','|'],'title':[['Ti','Search'],['tle']],'title_pos':'center','footer':[['Ti','Search'],['tle']]})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':21,'col':40,'width':6,'height':30,'border':'double','title':[['Ti','Search'],['tle']],'title_pos':'right','focusable':0})
silent call feedkeys("Gihello\<Esc>ggyyp", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':18,'col':0,'width':6,'height':3,'border':'double'})
silent call feedkeys("o\<CR>\<CR>\<CR>new\<Esc>zt10j", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':2,'col':90,'width':1,'height':8,'border':'solid','footer':'x','footer_pos':'center'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'cursor','row':0,'col':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'zindex':90})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'win','row':1,'col':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'win':1000})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'cursor','row':2,'col':70,'width':40,'height':30,'anchor':'NE','border':['','=','','']})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':30,'col':70,'width':40,'height':30,'anchor':'NW','border':'solid','zindex':1})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':21,'col':70,'width':20,'height':2,'border':'none','title':'a very long title that does not fit','title_pos':'right'})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'win','row':21,'col':-3,'width':85,'height':5,'anchor':'NE','border':['','','','|'],'footer':[['Ti','Search'],['tle']],'footer_pos':'left'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':21,'col':70,'width':1,'height':30,'border':[['*','Search'],'~'],'title':'x','title_pos':'right','zindex':1})
silent call feedkeys("A more\<Esc>\<C-E>zt", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'cursor','row':1,'col':40,'width':20,'height':2,'anchor':'SW','border':['','=','',''],'title':[['Ti','Search'],['tle']],'title_pos':'center'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':2,'col':70,'width':40,'height':3,'anchor':'SW','border':['','=','',''],'zindex':40})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':10,'col':-3,'width':3,'height':3,'border':'rounded','title':'a very long title that does not fit','title_pos':'left','zindex':150})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':-2,'col':10,'width':10,'height':5,'border':'solid'})
silent call feedkeys("GGddzt", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call T("nvim_open_win(0, 0, {'row':1,'col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':0,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[1]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['a','b','c']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['','a']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, 3)")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'split':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':[]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'vertical':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, 3)")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:w2 = nvim_open_win(0, 0, {'relative':'editor','row':9,'col':26,'width':10,'height':3,'border':'single'})
let g:ev = []
call L(win_getid(), Wins())
call X('call nvim_win_hide(0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w1, 1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('split')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('$close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':-3,'width':3,'height':1,'anchor':'SW','border':'rounded','footer':'Title','footer_pos':'left'})
let g:w1 = nvim_open_win(0, 1, {'relative':'editor','row':18,'col':1,'width':85,'height':2,'border':'double','title':'a very long title that does not fit','title_pos':'left','zindex':40})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'win','row':5,'col':79,'width':3,'height':2,'anchor':'SW','border':'shadow','title':'a very long title that does not fit','title_pos':'left','footer':'x','footer_pos':'center','fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'focusable':'a'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'shadow'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'single','footer':'t','footer_pos':'mid'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'split':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, 3)")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('call win_gotoid(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('$close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('split')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd x')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'win','row':0,'col':79,'width':1,'height':5,'border':'single','title':'Title','title_pos':'right'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'hide':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'width':5})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'title':'yy'})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'footer':'f','footer_pos':'right'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':2,'col':1,'width':6,'height':8,'border':['','=','',''],'title':[['日本','Error']],'title_pos':'center','zindex':40,'style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'hide':1})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'border':'single'})
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('hide')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('quit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('enew')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd W')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'hide':1})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('bnext')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('3wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call nvim_win_set_config(g:w1, {'focusable':0})")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd W')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only!')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'win','row':10,'col':70,'width':3,'height':3,'anchor':'SE','border':'bold'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':'shadow'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'width':-3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'bufpos':[0,0]})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'zindex':90})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'win','row':-2,'col':79,'width':40,'height':1,'border':'bold','title':[['日本','Error']],'title_pos':'right','footer':[['Ti','Search'],['tle']],'footer_pos':'right','style':'minimal','focusable':0,'fixed':1})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':40,'width':85,'height':1,'anchor':'SE','border':['','','','|'],'title':'Title'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'focusable':0})
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd b')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('enew')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'noautocmd':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','win':1000,'row':2,'col':3,'width':4,'height':1,'border':'double'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1.5,'col':2.7,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'row':1,'col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(99, 0, {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':21,'col':79,'width':85,'height':5})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'anchor':'NE','relative':'editor','row':2,'col':20})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'style':'minimal'})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'width':5})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'col':3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':18,'col':70,'width':1,'height':1,'anchor':'SW','border':'shadow','zindex':150,'focusable':0,'fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':0,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','row':1,'col':2,'width':3,'height':2,'win':99})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[1]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'single','footer':'t','footer_pos':'mid'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':[]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 'x', {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':-1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'_cmdline_offset':4})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'single','footer':'t','footer_pos':'mid'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'shadow'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':'foo'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, 3)")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':-2,'col':1,'width':3,'height':2,'style':'minimal'})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':0,'col':0,'width':10,'height':1,'border':'none','footer':[['Ti','Search'],['tle']],'style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'border':'single'})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('2wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('buffer 1')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('enew')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd o')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd W')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':90,'width':20,'height':3,'border':[['*','Search'],'~'],'title':'a very long title that does not fit','footer':'x','footer_pos':'right','fixed':1})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'cursor','row':0,'col':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'noautocmd':0})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title_pos':'left'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'title':''})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'cursor','row':30,'col':79,'width':40,'height':8,'border':['','','','|'],'zindex':40})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'win','row':5,'col':40,'width':3,'height':8,'border':['+','-','+','|']})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'editor','row':21,'col':10,'width':85,'height':5,'anchor':'NE','border':['a','b','c','d','e','f','g','h'],'footer':'x'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'cursor','row':2,'col':0,'width':3,'height':8,'anchor':'NW','border':'rounded'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'mouse':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'zindex':90})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'win','win':-1,'row':0,'col':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'border':['x',['y','Search']]})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':21,'col':0,'width':1,'height':1,'anchor':'NE','border':['a','b','c','d','e','f','g','h'],'title':'Title','title_pos':'right','zindex':150,'focusable':0})
silent call feedkeys("x\<C-E>ggyyp", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'win','row':0,'col':0,'width':40,'height':3,'border':'double'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'win','bufpos':[1],'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'zindex':0})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['','a']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'single','title':'t','title_pos':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'win':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','win':1000,'row':2,'col':3,'width':4,'height':1,'border':'double'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, [], {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':2,'col':3,'width':10,'height':3,'border':'solid','title':'a very long title that does not fit','title_pos':'left','zindex':60,'focusable':0})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'editor','row':4,'col':6})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'col':3})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'win','row':1,'col':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'hide':0})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'cursor','row':10,'col':0,'width':40,'height':2,'border':'solid','title':'a very long title that does not fit','title_pos':'left'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'row':3})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'col':3})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'anchor':'SE'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'cursor','row':5,'col':79,'width':85,'height':5,'anchor':'SW','border':'shadow','title':[['日本','Error']],'title_pos':'left','footer':[['Ti','Search'],['tle']],'footer_pos':'center','focusable':0})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'win','row':-2,'col':-3,'width':3,'height':8,'border':'double','title':'Title','title_pos':'center'})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'relative':'editor','row':4,'col':6})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':'none'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'row':3})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'border':['x',['y','Search']]})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'hide':1})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'border':'single'})
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd W')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('$close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('3wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':5,'col':10,'width':85,'height':2,'anchor':'NW','border':['a','b','c','d','e','f','g','h'],'footer':'a very long title that does not fit'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'win','row':2,'col':79,'width':10,'height':30,'border':'double','footer':'a very long title that does not fit','zindex':40})
let g:w1 = nvim_open_win(0, 1, {'relative':'win','row':18,'col':90,'width':1,'height':1,'border':['','=','',''],'title':[['日本','Error']],'title_pos':'center','footer':'Title','footer_pos':'center'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'win','row':0,'col':1,'width':20,'height':1,'anchor':'SE','border':'shadow','title':[['Ti','Search'],['tle']],'title_pos':'right','focusable':0})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':18,'col':0,'width':20,'height':1,'anchor':'NE','border':'double','title':[['Ti','Search'],['tle']],'title_pos':'left','footer':'x','footer_pos':'left','zindex':150})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':21,'col':79,'width':6,'height':8,'anchor':'NE','border':'single','title':'x','title_pos':'center','zindex':250,'style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'win','row':18,'col':40,'width':3,'height':5,'border':['','=','',''],'title':[['Ti','Search'],['tle']],'title_pos':'right','zindex':250,'style':'minimal'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':10,'col':90,'width':40,'height':1,'anchor':'SW','border':['+','-','+','|'],'footer':[['Ti','Search'],['tle']],'footer_pos':'left'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'win','row':5,'col':90,'width':3,'height':30,'border':'shadow'})
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'width':-3})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'border':['x',['y','Search']]})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':'yy'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':'rounded'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':30,'col':40,'width':40,'height':3,'border':'solid','footer':'Title','footer_pos':'right','zindex':1})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':18,'col':1,'width':6,'height':30,'border':'solid'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'win','row':-2,'col':3,'width':20,'height':3,'anchor':'NE','border':'solid'})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'bufpos':[0,0]})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'relative':'win','win':-1,'row':0,'col':0})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'noautocmd':0})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'win':1000})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':3,'width':10,'height':30,'anchor':'SW','border':'bold','footer':'Title','focusable':0})
let g:w1 = nvim_open_win(0, 1, {'relative':'cursor','row':2,'col':10,'width':6,'height':5,'anchor':'NW','border':'rounded','zindex':1,'style':'minimal','focusable':0})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':3,'width':10,'height':5,'anchor':'SE','border':'double','style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'border':'single'})
let g:ev = []
call L(win_getid(), Wins())
call X('call nvim_win_close(g:w1, 1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('split')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call win_gotoid(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('$close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'hide':1})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:w2 = nvim_open_win(0, 1, {'relative':'editor','row':9,'col':26,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('call nvim_win_close(g:w0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('9wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('set modified')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('vsplit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('edit #')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('quit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'cursor','row':21,'col':1,'width':40,'height':2,'border':['+','-','+','|'],'footer':[['Ti','Search'],['tle']],'footer_pos':'right','zindex':1})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'zindex':90})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'external':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'hide':1})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':30,'col':90,'width':20,'height':5,'anchor':'NW','border':['+','-','+','|'],'title':'a very long title that does not fit','title_pos':'center'})
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'border':'rounded'})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'focusable':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'relative':'cursor','row':0,'col':0})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'win','row':2,'col':70,'width':40,'height':1,'anchor':'SE','border':['','','','|']})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'win','row':2,'col':40,'width':40,'height':8,'anchor':'SW','border':['','','','|'],'title':[['Ti','Search'],['tle']],'title_pos':'right','footer':'a very long title that does not fit'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':-2,'col':3,'width':20,'height':2,'border':['+','-','+','|'],'footer':'a very long title that does not fit','footer_pos':'right'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'mouse':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'title':''})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':'none'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'anchor':'SE'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'hide':1})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'hide':1})
let g:ev = []
call L(win_getid(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(1000, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('buffer 1')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('quit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'hide':1})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd W')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('9wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(1000, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('$close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('new')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':70,'width':1,'height':5,'border':'double','footer':[['日本','Error']],'footer_pos':'center','style':'minimal','fixed':1})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':30,'col':1,'width':85,'height':3,'border':'none'})
let g:w2 = nvim_open_win(0, 0, {'relative':'editor','row':30,'col':40,'width':10,'height':1,'border':[['*','Search'],'~'],'focusable':0})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'hide':1})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('split')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call nvim_win_set_config(g:w0, {'hide':1})")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('$close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('bnext')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('3wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'bufpos':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'split':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'bad'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[1]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'zindex':'a'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'foo':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 1, {'relative':'editor','row':0,'col':0,'width':1,'height':1})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'footer_pos':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'width':3,'height':2,'win':1000})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':'xx'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':'x','col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'bad'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[['x','Search'],'y']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(99, 0, {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'cursor','row':-2,'col':3,'width':1,'height':5,'anchor':'SE','border':'none','title':'a very long title that does not fit','title_pos':'right'})
let g:w1 = nvim_open_win(0, 0, {'relative':'cursor','row':-2,'col':-3,'width':1,'height':8,'border':'bold','title':[['日本','Error']],'title_pos':'left','zindex':60,'style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'win','row':30,'col':0,'width':20,'height':30})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'anchor':'NE','relative':'editor','row':2,'col':20})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'width':-3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'border':'none'})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'title_pos':'left'})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'cursor','row':10,'col':0,'width':40,'height':8,'anchor':'NE','border':'double','title':'x','title_pos':'right','fixed':1})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'cursor','row':0,'col':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':''})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'width':5})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'footer':'f','footer_pos':'right'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'cursor','row':10,'col':-3,'width':20,'height':30,'border':['a','b','c','d','e','f','g','h'],'footer':'a very long title that does not fit','footer_pos':'left','zindex':1})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'cursor','row':1,'col':0,'width':1,'height':5,'anchor':'SE'})
let g:w2 = nvim_open_win(g:fb, 1, {'relative':'win','row':18,'col':0,'width':40,'height':1,'border':'bold'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'cursor','row':2,'col':0,'width':40,'height':30,'border':['a','b','c','d','e','f','g','h'],'title':'Title','title_pos':'center','footer':'Title','footer_pos':'center','style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'focusable':0})
let g:w2 = nvim_open_win(g:fb, 1, {'relative':'editor','row':9,'col':26,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('bnext')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('hide')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call nvim_win_set_config(g:w1, {'focusable':0})")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':10,'col':1,'width':40,'height':1,'border':['a','b','c','d','e','f','g','h'],'footer':'x','footer_pos':'right','style':'minimal'})
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'hide':1})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':'z','title_pos':'center'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'hide':0})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'row':3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'hide':1})
let g:ev = []
call L(win_getid(), Wins())
call X('close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd t')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call setline(1, 'changed')")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':21,'col':70,'width':20,'height':3,'anchor':'SE','border':'bold','zindex':1})
silent call feedkeys("10jxG", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':0,'col':90,'width':85,'height':5,'border':'shadow','footer':'x','focusable':0})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':18,'col':1,'width':85,'height':5,'anchor':'NE','zindex':1})
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'height':4})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'fixed':1})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':'shadow'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'focusable':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'cursor','row':18,'col':40,'width':85,'height':2,'border':'none','title':'a very long title that does not fit','footer':'a very long title that does not fit','footer_pos':'left'})
let g:w1 = nvim_open_win(0, 0, {'relative':'cursor','row':30,'col':1,'width':3,'height':8,'border':'solid','footer':'a very long title that does not fit','footer_pos':'center','style':'minimal'})
let g:w2 = nvim_open_win(0, 0, {'relative':'editor','row':21,'col':10,'width':20,'height':30,'anchor':'SW','border':['+','-','+','|'],'title':'Title','title_pos':'right','footer':[['Ti','Search'],['tle']],'footer_pos':'right'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':30,'col':10,'width':3,'height':1,'border':'rounded','fixed':1})
silent call feedkeys("x\<C-D>\<C-E>", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'win','row':1,'col':70,'width':85,'height':8,'border':'bold','title':'x','footer':'a very long title that does not fit'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':30,'col':10,'width':6,'height':3,'anchor':'SE','border':['','','','|'],'title':[['Ti','Search'],['tle']],'title_pos':'left','footer':[['日本','Error']],'footer_pos':'center'})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'relative':'editor','row':4,'col':6})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'bufpos':[0,0]})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'border':['x',['y','Search']]})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'anchor':'SE'})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'shadow'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'row':1,'col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'bufpos':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'width':3,'height':2,'win':1000})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'focusable':0,'mouse':1,'hide':1,'fixed':1,'zindex':7})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win('x', 0, {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('only')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('buffer 1')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call setline(1, 'changed')")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'win','row':1,'col':2,'width':3,'height':2,'win':99})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title_pos':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'focusable':'a'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':-1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, [], {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':79,'width':1,'height':1,'border':'bold','style':'minimal'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'zindex':90})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'noautocmd':1})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':'yy'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':0,'col':10,'width':3,'height':1,'anchor':'NE','border':['','','','|'],'title':'Title','title_pos':'center','zindex':250})
silent call feedkeys("A more\<Esc>ztu", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':0,'width':3,'height':3,'anchor':'NE','border':['','','','|']})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'footer':'f','footer_pos':'right'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'zindex':90})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':'none'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title_pos':'left'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('hide')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('9wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only!')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('set modified')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':40,'width':20,'height':3,'border':['','','','|'],'title':'a very long title that does not fit','title_pos':'center'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'cursor','row':18,'col':3,'width':10,'height':5,'anchor':'NW','border':'solid'})
let g:w2 = nvim_open_win(g:fb, 1, {'relative':'cursor','row':10,'col':1,'width':85,'height':30})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'cursor','row':-2,'col':10,'width':6,'height':1,'border':'shadow','title':'Title','title_pos':'right','footer':[['日本','Error']],'footer_pos':'left'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'fixed':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'row':3})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'external':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'hide':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':10,'col':90,'width':3,'height':5,'anchor':'SE','border':'double','title':[['日本','Error']],'title_pos':'center'})
silent call feedkeys("ztxG", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'cursor','row':10,'col':79,'width':85,'height':5,'anchor':'SE','border':['','=','',''],'title':[['日本','Error']],'title_pos':'right','focusable':0})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'row':3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'height':4})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'col':3})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'cursor','row':1,'col':0,'width':40,'height':8,'anchor':'SW','border':'solid'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':1,'width':20,'height':2,'anchor':'SW','border':['+','-','+','|'],'footer':'x','footer_pos':'center'})
let g:w2 = nvim_open_win(0, 0, {'relative':'cursor','row':2,'col':40,'width':1,'height':30,'border':'none','footer':'Title','zindex':50})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':-2,'col':10,'width':1,'height':1,'border':'none','footer':'x','footer_pos':'center','zindex':50})
silent call feedkeys("\<C-D>jjjihello\<Esc>", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'cursor','row':18,'col':79,'width':3,'height':3,'anchor':'SE','border':'rounded','footer':'x','footer_pos':'center','style':'minimal'})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'external':1})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'anchor':'SE'})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'win','row':1,'col':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'mouse':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(0, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:w2 = nvim_open_win(g:fb, 1, {'relative':'editor','row':9,'col':26,'width':10,'height':3,'focusable':0})
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('bnext')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('edit #')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'hide':1})
let g:w1 = nvim_open_win(0, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'border':'single'})
let g:ev = []
call L(win_getid(), Wins())
call X('set modified')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only!')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('$close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('3wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('hide')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'win','row':30,'col':-3,'width':6,'height':2,'border':['','','','|'],'focusable':0})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':['x',['y','Search']]})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'external':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'style':'minimal'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'footer':'f','footer_pos':'right'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'win','row':30,'col':-3,'width':40,'height':3,'anchor':'SW','border':'bold','title':[['日本','Error']],'title_pos':'right','zindex':50})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'editor','row':4,'col':6})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'col':3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'border':['x',['y','Search']]})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'win','row':10,'col':0,'width':20,'height':8,'border':['a','b','c','d','e','f','g','h'],'style':'minimal'})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'cursor','row':1,'col':70,'width':40,'height':5,'anchor':'SW','border':'shadow','title':[['日本','Error']],'title_pos':'left'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':0,'col':-3,'width':10,'height':30,'border':'single','zindex':50})
silent call feedkeys("\<C-E>xu", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':2,'col':3,'width':10,'height':30,'anchor':'SW','border':'rounded'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'win','row':2,'col':90,'width':1,'height':1,'anchor':'SW','border':'bold','footer':[['日本','Error']],'style':'minimal','fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':10,'col':-3,'width':6,'height':3,'anchor':'NE','fixed':1})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'focusable':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'mouse':0})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'cursor','row':0,'col':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'height':4})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'win','row':1,'col':-3,'width':3,'height':30,'border':'rounded','title':[['日本','Error']],'title_pos':'center','zindex':1})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'external':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'border':['x',['y','Search']]})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'relative':'editor','row':4,'col':6})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'width':-3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'cursor','row':1,'col':79,'width':10,'height':3,'anchor':'SW','border':['+','-','+','|']})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'cursor','row':21,'col':1,'width':40,'height':3,'border':[['*','Search'],'~'],'title':[['Ti','Search'],['tle']],'title_pos':'right','style':'minimal'})
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'border':'shadow'})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'fixed':1})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'focusable':0})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'bufpos':[0,0]})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call win_gotoid(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only!')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(1000, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'win','row':1,'col':3,'width':85,'height':8,'anchor':'NE','border':'single','title':[['Ti','Search'],['tle']],'title_pos':'left','focusable':0})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'win','row':2,'col':1,'width':40,'height':8,'border':['a','b','c','d','e','f','g','h'],'focusable':0})
let g:w2 = nvim_open_win(0, 0, {'relative':'editor','row':10,'col':3,'width':1,'height':30,'border':[['*','Search'],'~']})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':18,'col':0,'width':40,'height':2,'anchor':'NE','border':['','','','|'],'title':'Title','zindex':50,'fixed':1})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'cursor','row':30,'col':0,'width':10,'height':5,'border':[['*','Search'],'~'],'style':'minimal'})
let g:w2 = nvim_open_win(0, 0, {'relative':'editor','row':30,'col':-3,'width':40,'height':8,'border':'single'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'shadow'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'cursor','row':1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'noautocmd':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'footer_pos':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'foo':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, 3)")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'win','row':21,'col':0,'width':3,'height':1,'border':['','=','',''],'zindex':150,'focusable':0})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'border':['x',['y','Search']]})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'fixed':1})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'anchor':'SE'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':18,'col':0,'width':6,'height':3,'border':'single'})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':18,'col':70,'width':1,'height':2,'anchor':'SW','border':'rounded'})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'win','row':0,'col':40,'width':1,'height':3,'anchor':'NW','border':[['*','Search'],'~'],'zindex':250,'fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'border':'single'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd o')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd b')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('3wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':2,'col':-3,'width':40,'height':3,'anchor':'SE','border':['a','b','c','d','e','f','g','h'],'title':[['Ti','Search'],['tle']],'title_pos':'center','footer':'x','footer_pos':'right','zindex':60,'style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'win','row':30,'col':3,'width':3,'height':5,'anchor':'NW','border':'none'})
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'border':3})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'fixed':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'border':['x',['y','Search']]})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'shadow'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['a','b','c']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','bufpos':[1],'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'win':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'width':3,'height':2,'win':1000})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, [], {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':2,'col':40,'width':3,'height':5,'border':['','=','',''],'style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'laststatus','row':-1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':0,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'external':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'solid','title':[['a','Search'],['b']],'footer':'ft','footer_pos':'center'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'foo':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['','a']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(99, 0, {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':0,'col':40,'width':10,'height':5})
let g:w1 = nvim_open_win(0, 1, {'relative':'win','row':-2,'col':90,'width':20,'height':3,'border':'rounded','fixed':1})
let g:w2 = nvim_open_win(0, 0, {'relative':'cursor','row':21,'col':90,'width':40,'height':30,'border':'none'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'hide':1})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('$close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('bnext')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('9wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('3wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'zindex':0})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['a','b','c']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'tabline','row':1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'shadow'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, [], {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':10,'col':70,'width':6,'height':2,'anchor':'SE','border':[['*','Search'],'~'],'title':'Title','zindex':50})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':30,'col':-3,'width':1,'height':8,'anchor':'NE','border':['+','-','+','|'],'title':[['Ti','Search'],['tle']],'focusable':0})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'bufpos':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','row':1,'col':2,'width':3,'height':2,'win':99})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':'x','col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'noautocmd':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, 3)")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':-2,'col':10,'width':1,'height':30,'border':[['*','Search'],'~'],'title':[['日本','Error']],'title_pos':'left','footer':'a very long title that does not fit','footer_pos':'right','zindex':250,'focusable':0})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = nvim_open_win(0, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:w2 = nvim_open_win(0, 0, {'relative':'editor','row':9,'col':26,'width':10,'height':3,'focusable':0})
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd W')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('hide')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('vsplit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call win_gotoid(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('enew')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'hide':1})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'hide':1})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'editor','row':9,'col':26,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('split')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd W')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('hide')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('vsplit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('buffer 1')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':10,'width':1,'height':3,'border':'bold','style':'minimal','focusable':0})
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'external':1})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'hide':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'row':3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'style':'minimal'})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':1,'width':3,'height':30,'anchor':'SW','border':'none','focusable':0})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'mouse':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'border':3})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'footer':'f','footer_pos':'right'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'win','row':1,'col':-3,'width':40,'height':1,'anchor':'NE','border':'single'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':40,'width':85,'height':3,'border':'bold','title':[['日本','Error']],'title_pos':'left'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'border':'single'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'hide':1})
let g:ev = []
call L(win_getid(), Wins())
call X("call nvim_win_set_config(g:w0, {'hide':1})")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('buffer 1')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd x')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(1000, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('new')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':3,'width':1,'height':1,'border':['','','','|'],'title':'a very long title that does not fit','title_pos':'right','style':'minimal'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'hide':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'relative':'cursor','row':0,'col':0})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'mouse':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':'yy'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':79,'width':1,'height':5,'border':'single','title':'Title','footer':'a very long title that does not fit','footer_pos':'center','style':'minimal','focusable':0})
silent call feedkeys("\<C-D>ihello\<Esc>Gdd", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('split')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('9wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call win_gotoid(g:w1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':18,'col':3,'width':20,'height':5,'border':'shadow'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':21,'col':70,'width':40,'height':3,'border':'solid','title':[['日本','Error']],'title_pos':'center','style':'minimal','fixed':1})
let g:w1 = nvim_open_win(0, 0, {'relative':'win','row':2,'col':70,'width':3,'height':3,'anchor':'SW','border':['','=','',''],'footer':[['Ti','Search'],['tle']]})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':90,'width':1,'height':8,'border':['','','','|'],'footer':[['日本','Error']],'footer_pos':'left','style':'minimal'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':70,'width':40,'height':5,'anchor':'NW','zindex':40})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':79,'width':85,'height':8,'border':'shadow','footer':[['日本','Error']],'footer_pos':'center'})
let g:w1 = nvim_open_win(0, 1, {'relative':'win','row':1,'col':79,'width':1,'height':1,'anchor':'SW','border':[['*','Search'],'~'],'title':'Title','title_pos':'left','focusable':0})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('call nvim_win_close(g:w0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('hide')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only!')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('vsplit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':21,'col':-3,'width':20,'height':5,'border':'shadow','style':'minimal'})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':0,'col':70,'width':10,'height':8,'border':'none','fixed':1})
let g:w2 = nvim_open_win(0, 0, {'relative':'editor','row':18,'col':0,'width':10,'height':5,'anchor':'NW','border':'double','title':'x','title_pos':'center','focusable':0})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':30,'col':3,'width':1,'height':3,'anchor':'SE','border':['','=','','']})
let g:w1 = nvim_open_win(0, 1, {'relative':'cursor','row':5,'col':79,'width':20,'height':30,'border':'double','footer':'x','footer_pos':'right','zindex':50})
let g:w2 = nvim_open_win(g:fb, 1, {'relative':'editor','row':30,'col':70,'width':10,'height':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':5,'col':90,'width':20,'height':3,'border':'single','title':[['日本','Error']],'title_pos':'center','zindex':250})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':-2,'col':-3,'width':20,'height':8,'anchor':'SE','border':'shadow','title':[['日本','Error']],'title_pos':'left'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':79,'width':20,'height':30,'border':['','=','','']})
silent call feedkeys("10jGA more\<Esc>", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':30,'col':70,'width':20,'height':30,'anchor':'SE','border':['a','b','c','d','e','f','g','h']})
silent call feedkeys("Gddo\<CR>\<CR>\<CR>new\<Esc>x", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':10,'col':40,'width':3,'height':3,'border':['','','','|']})
silent call feedkeys("xGddA more\<Esc>", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'width':3,'height':2,'win':1000})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':[3]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['','a']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'bad'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, 3)")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':30,'col':79,'width':40,'height':8,'border':'shadow','title':'a very long title that does not fit','zindex':1})
silent call feedkeys("jjjG\<C-D>", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd t')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('buffer 1')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call T("nvim_open_win(0, 0, {'external':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'cursor','row':1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[['x','Search'],'y']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'zindex':'a'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','row':0,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'single','footer':'t','footer_pos':'mid'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 'x', {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':10,'col':0,'width':10,'height':5,'anchor':'SW','border':['+','-','+','|'],'title':[['日本','Error']],'title_pos':'left'})
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'hide':1})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'win','win':-1,'row':0,'col':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'border':3})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':''})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':10,'col':70,'width':20,'height':5,'border':'bold','title':[['Ti','Search'],['tle']],'title_pos':'left'})
let g:w1 = nvim_open_win(0, 1, {'relative':'editor','row':30,'col':0,'width':3,'height':2,'zindex':50})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'editor','row':10,'col':70,'width':3,'height':5,'anchor':'SW','border':'bold'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':21,'col':90,'width':3,'height':3,'anchor':'NW','zindex':250,'focusable':0})
silent call feedkeys("10jggyypGdd", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':90,'width':20,'height':3})
silent call feedkeys("xuggyyp", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':'t'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title_pos':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'bufpos':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['a','','b','']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'external':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, [], {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('set modified')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call win_gotoid(g:w1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd b')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'win','row':-2,'col':0,'width':20,'height':30,'border':'solid','footer':[['日本','Error']],'footer_pos':'center'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'anchor':'NE','relative':'editor','row':2,'col':20})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'relative':'win','row':1,'col':1})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'hide':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'hide':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':10,'col':70,'width':20,'height':8,'anchor':'SW','border':[['*','Search'],'~'],'footer':'x'})
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'relative':'win','win':-1,'row':0,'col':0})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'win','row':1,'col':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'win':1000})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'external':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[['x','Search'],'y']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'solid','title':[['a','Search'],['b']],'footer':'ft','footer_pos':'center'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'foo','row':1,'col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[[1]]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win('x', 0, {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':0,'col':-3,'width':3,'height':2,'border':'solid','footer':[['日本','Error']],'focusable':0,'fixed':1})
silent call feedkeys("ztGjjj", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'win','row':2,'col':70,'width':20,'height':2,'anchor':'SE','border':'single','zindex':1,'fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':2,'col':79,'width':40,'height':8,'border':'bold'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':0,'width':20,'height':2,'border':'bold','footer':'Title','footer_pos':'right','zindex':1})
let g:w2 = nvim_open_win(0, 0, {'relative':'editor','row':-2,'col':1,'width':6,'height':5,'border':'solid'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(0, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'hide':1})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'editor','row':9,'col':26,'width':10,'height':3,'focusable':0})
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call win_gotoid(g:w1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call win_gotoid(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'cursor','row':2,'col':90,'width':1,'height':30,'anchor':'SW','border':'solid'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'tabline','row':1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'cursor','row':1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'zindex':'a'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'solid','title':[['a','Search'],['b']],'footer':'ft','footer_pos':'center'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, [], {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':10,'col':0,'width':1,'height':3,'border':'rounded','footer':[['日本','Error']],'footer_pos':'left'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'footer':'f','footer_pos':'right'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'border':'none'})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'anchor':'NE','relative':'editor','row':2,'col':20})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':'shadow'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':10,'col':0,'width':3,'height':2,'anchor':'SW','border':['','=','',''],'title':'Title','footer':'x','footer_pos':'left'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'cursor','row':-2,'col':70,'width':20,'height':30,'border':['','','','|'],'zindex':150})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'border':'single'})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'border':'single'})
let g:ev = []
call L(win_getid(), Wins())
call X('split')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(1000, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd o')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('9wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'focusable':'a'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'win':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[1]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'single','title':'t','title_pos':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 'x', {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'border':'single'})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('edit #')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('3wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call nvim_win_set_config(g:w0, {'hide':1})")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd W')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[[]]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'_cmdline_offset':4})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['a','b','c']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'single','title':'t','title_pos':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, [], {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':3,'width':3,'height':1,'anchor':'SW','border':['a','b','c','d','e','f','g','h'],'title':[['Ti','Search'],['tle']],'title_pos':'center','footer':'Title','footer_pos':'left','zindex':150})
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'anchor':'NE','relative':'editor','row':2,'col':20})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'hide':1})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'bufpos':[0,0]})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'noautocmd':1})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':21,'col':-3,'width':1,'height':30,'anchor':'NE','border':'rounded','zindex':50})
silent call feedkeys("10jx\<C-D>", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':21,'col':3,'width':6,'height':2,'border':'shadow','title':[['日本','Error']],'fixed':1})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':10,'col':70,'width':6,'height':5,'border':['','=','','']})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'editor','row':21,'col':79,'width':20,'height':2,'anchor':'SW','border':'none','footer':'a very long title that does not fit','focusable':0})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'win','row':-2,'col':40,'width':6,'height':30,'border':'double','zindex':40})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':-2,'col':90,'width':40,'height':2,'anchor':'SE','border':'single','style':'minimal'})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'noautocmd':1})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'width':-3})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'row':3})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'win','row':21,'col':3,'width':6,'height':30,'border':[['*','Search'],'~'],'title':[['Ti','Search'],['tle']],'title_pos':'left','footer':'a very long title that does not fit','footer_pos':'left','zindex':150})
let g:w1 = nvim_open_win(0, 1, {'relative':'cursor','row':10,'col':40,'width':85,'height':1,'border':'double','footer':'a very long title that does not fit'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':-1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'shadow'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'_cmdline_offset':4})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'row':1,'col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'footer_pos':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'laststatus','row':-1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, 3)")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'win','row':18,'col':10,'width':6,'height':30,'border':'shadow','footer':'a very long title that does not fit','footer_pos':'center'})
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'external':1})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':'z','title_pos':'center'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'width':5})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'hide':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
split
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':-2,'col':70,'width':10,'height':2,'anchor':'NE','border':[['*','Search'],'~'],'title':'x','title_pos':'center','style':'minimal','focusable':0})
silent call feedkeys("xihello\<Esc>Gdd", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'cursor','row':-2,'col':0,'width':20,'height':30,'anchor':'SE','border':[['*','Search'],'~'],'title':'x','focusable':0})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'relative':'editor','row':4,'col':6})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'width':5})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'focusable':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':''})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'none','title':'t','title_pos':'right'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':'MINIMAL'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'row':1,'col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'foo':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, 3)")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'hide':1})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'editor','row':9,'col':26,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call nvim_win_set_config(g:w1, {'focusable':0})")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('3wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'win','row':2,'col':10,'width':10,'height':1,'border':['','=','',''],'footer':[['日本','Error']],'footer_pos':'center','zindex':250})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'anchor':'SE'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':'z','title_pos':'center'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'width':5})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'win','row':21,'col':-3,'width':10,'height':30,'anchor':'NE','border':'solid','title':'Title','footer':'a very long title that does not fit','footer_pos':'center','fixed':1})
let g:w1 = nvim_open_win(0, 0, {'relative':'win','row':0,'col':90,'width':1,'height':1,'border':['','=','',''],'title':[['日本','Error']],'title_pos':'left','footer':'a very long title that does not fit','footer_pos':'right'})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'editor','row':-2,'col':40,'width':85,'height':3,'border':'single','style':'minimal','fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'EDITOR','row':1,'col':2,'width':3,'height':2,'anchor':'se'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'split':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'bufpos':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['a','b','c']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':'MINIMAL'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(99, 0, {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'cursor','row':0,'col':79,'width':40,'height':8,'anchor':'SE','border':'shadow','title':[['Ti','Search'],['tle']],'title_pos':'right','footer':[['Ti','Search'],['tle']],'footer_pos':'right','zindex':40})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':10,'col':3,'width':6,'height':1,'border':'rounded','style':'minimal','focusable':0})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'editor','row':10,'col':-3,'width':1,'height':2,'anchor':'NW','border':['','','','|'],'style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'hide':1})
let g:ev = []
call L(win_getid(), Wins())
call X('enew')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(1000, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd b')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('set modified')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('2close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(1000, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call setline(1, 'changed')")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('vsplit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'win','row':10,'col':79,'width':6,'height':8,'anchor':'SE','style':'minimal'})
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'relative':'editor','row':4,'col':6})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'anchor':'SE'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'border':3})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'relative':'win','win':-1,'row':0,'col':0})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'border':'single'})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'hide':1})
let g:ev = []
call L(win_getid(), Wins())
call X('$close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('edit #')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':10,'width':20,'height':2,'border':['','=','',''],'title':'x','title_pos':'center','zindex':250})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':'rounded'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'hide':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':['x',['y','Search']]})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'row':3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':30,'col':70,'width':3,'height':3,'border':['a','b','c','d','e','f','g','h'],'title':'a very long title that does not fit','title_pos':'right','fixed':1})
silent call feedkeys("xGggyyp", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':18,'col':3,'width':20,'height':5,'border':['+','-','+','|'],'title':'a very long title that does not fit','title_pos':'center','zindex':60,'style':'minimal'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':''})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'external':1})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'relative':'win','win':-1,'row':0,'col':0})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'editor','row':4,'col':6})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['a','','b','']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':[3]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':'MINIMAL'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','bufpos':[1],'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'none','title':'t','title_pos':'right'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 1, {'relative':'editor','row':0,'col':0,'width':1,'height':1})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'laststatus','row':-1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['ab']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','row':0,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1.5,'col':2.7,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[[1]]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, [], {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'cursor','row':18,'col':90,'width':40,'height':5,'anchor':'NW','border':'solid','title':[['Ti','Search'],['tle']],'title_pos':'left'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':30,'col':3,'width':85,'height':5,'anchor':'SE','border':'shadow','title':'Title','focusable':0})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'hide':1})
let g:ev = []
call L(win_getid(), Wins())
call X('enew')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd x')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd o')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('vsplit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'foo','row':1,'col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':'MINIMAL'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1.5,'col':2.7,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'noautocmd':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','bufpos':[1],'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 1, {'relative':'editor','row':0,'col':0,'width':1,'height':1})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'border':'single'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'focusable':0})
let g:ev = []
call L(win_getid(), Wins())
call X('only!')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('set modified')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd o')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('buffer 1')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w1, 1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd W')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('hide')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('set modified')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':0,'width':3,'height':8,'zindex':60})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'zindex':90})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'relative':'editor','row':4,'col':6})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'height':4})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':-2,'col':79,'width':20,'height':8,'border':'rounded','fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'hide':1})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:w2 = nvim_open_win(0, 0, {'relative':'editor','row':9,'col':26,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd o')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call nvim_win_set_config(g:w0, {'hide':1})")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w1, 1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd W')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['a','b','c']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'bad'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'foo','row':1,'col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'split':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'none','title':'t','title_pos':'right'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 1, {'relative':'editor','row':0,'col':0,'width':1,'height':1})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':-2,'col':70,'width':85,'height':30,'border':'single','zindex':40})
silent call feedkeys("Gddggyypo\<CR>\<CR>\<CR>new\<Esc>", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('call win_gotoid(g:w1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only!')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('$close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':30,'col':-3,'width':3,'height':3,'border':'bold','style':'minimal'})
silent call feedkeys("zt\<C-D>u", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'win','row':10,'col':90,'width':40,'height':2,'anchor':'NE','border':'single','style':'minimal','fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[['x','Search'],'y']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'external':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'zindex':0})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'split':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'width':3,'height':2,'win':1000})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'external':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, [], {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'hide':1})
let g:ev = []
call L(win_getid(), Wins())
call X('bnext')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only!')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call nvim_win_set_config(g:w1, {'focusable':0})")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('split')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'win','row':21,'col':-3,'width':10,'height':1})
let g:w1 = nvim_open_win(0, 0, {'relative':'win','row':18,'col':3,'width':20,'height':5,'anchor':'NE','border':'rounded'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':10,'col':-3,'width':85,'height':1,'anchor':'SE'})
silent call feedkeys("ggyyp\<C-E>zt", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:w2 = nvim_open_win(0, 0, {'relative':'editor','row':9,'col':26,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('call nvim_win_hide(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('quit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('vsplit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('call nvim_win_close(g:w1, 1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('9wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('hide')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('new')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'cursor','row':1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[1]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['a','b','c']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'row':1,'col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'foo':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['a','','b','']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, [], {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'cursor','row':1,'col':3,'width':85,'height':5,'border':['','=','',''],'footer':[['Ti','Search'],['tle']],'footer_pos':'right','zindex':1,'style':'minimal','fixed':1})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':'z','title_pos':'center'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'noautocmd':1})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'mouse':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'title':'yy'})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'border':'single'})
let g:ev = []
call L(win_getid(), Wins())
call X('buffer 1')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(1000, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only!')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('quit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'border':'single'})
let g:w1 = nvim_open_win(0, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'focusable':0})
let g:ev = []
call L(win_getid(), Wins())
call X("call setline(1, 'changed')")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':40,'width':85,'height':8,'border':['+','-','+','|'],'zindex':250})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':90,'width':10,'height':1,'border':['a','b','c','d','e','f','g','h'],'footer':'x','footer_pos':'left'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'split':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'focusable':0,'mouse':1,'hide':1,'fixed':1,'zindex':7})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'_cmdline_offset':4})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, [], {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call T("nvim_open_win(0, 0, {'external':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','row':1,'col':2,'width':3,'height':2,'win':99})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'_cmdline_offset':4})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'laststatus','row':-1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':'x','col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, 3)")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':-2,'col':1,'width':85,'height':5,'anchor':'SE','border':'rounded'})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':0,'col':90,'width':3,'height':1,'anchor':'NW','border':['','','','|'],'title':'a very long title that does not fit','title_pos':'center','focusable':0})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':30,'col':90,'width':85,'height':3,'anchor':'SE','border':[['*','Search'],'~'],'zindex':60})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'mouse':0})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'anchor':'SE'})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':'shadow'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'title':'z','title_pos':'center'})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'solid','title':[['a','Search'],['b']],'footer':'ft','footer_pos':'center'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'laststatus','row':-1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'shadow'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'bufpos':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1.5,'col':2.7,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, [], {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'win','row':0,'col':1,'width':1,'height':30,'border':['+','-','+','|'],'title':'Title','title_pos':'left','zindex':40})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':18,'col':79,'width':20,'height':2,'anchor':'SE','border':'solid','focusable':0,'fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','win':1000,'row':2,'col':3,'width':4,'height':1,'border':'double'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1.5,'col':2.7,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'bad'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':[]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':[3]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win('x', 0, {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':0,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'zindex':0})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'win':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'split':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 'x', {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('$close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('enew')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('bnext')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('split')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':0,'col':-3,'width':3,'height':3,'border':['','','','|'],'title':'a very long title that does not fit'})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'border':'none'})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'row':3})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'footer':'f','footer_pos':'right'})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':1,'width':3,'height':2,'anchor':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'external':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['','a']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['a','','b','']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':''})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win('x', 0, {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':10,'col':-3,'width':20,'height':8,'border':['','=','',''],'title':'Title','title_pos':'left','footer':[['Ti','Search'],['tle']],'footer_pos':'left','zindex':60})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'hide':1})
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('quit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call nvim_win_set_config(g:w0, {'hide':1})")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call win_gotoid(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'focusable':0})
let g:ev = []
call L(win_getid(), Wins())
call X('quit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('vsplit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd W')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('edit #')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call win_gotoid(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(1000, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':3,'width':1,'height':30,'anchor':'NE','border':'bold','zindex':50,'focusable':0})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':'yy'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'focusable':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':['x',['y','Search']]})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'col':3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','win':1000,'row':2,'col':3,'width':4,'height':1,'border':'double'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[[1]]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':0,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'win':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','bufpos':[1],'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win('x', 0, {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call T("nvim_open_win(0, 0, {'external':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['','a']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'style':'foo'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','win':1000,'row':2,'col':3,'width':4,'height':1,'border':'double'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':[]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'win':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 'x', {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'border':'single'})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'hide':1})
let g:ev = []
call L(win_getid(), Wins())
call X('2close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('hide')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd o')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('buffer 1')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(1000, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'cursor','row':18,'col':70,'width':3,'height':5,'anchor':'NE','border':'double','footer':'a very long title that does not fit','footer_pos':'right','zindex':150,'focusable':0})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'win','row':18,'col':90,'width':6,'height':2,'anchor':'SW','border':['a','b','c','d','e','f','g','h'],'title':[['日本','Error']],'fixed':1})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'fixed':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'anchor':'NE','relative':'editor','row':2,'col':20})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'style':'minimal'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'cursor','row':0,'col':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('enew')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('quit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('hide')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call nvim_win_set_config(g:w0, {'hide':1})")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':10,'col':70,'width':40,'height':8,'border':'solid','fixed':1})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'editor','row':4,'col':6})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':'shadow'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'border':['x',['y','Search']]})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'win','win':-1,'row':0,'col':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'win','row':2,'col':70,'width':40,'height':8,'border':'double','title':'Title','title_pos':'left','footer':'x','footer_pos':'left','zindex':60})
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'hide':0})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':'rounded'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'mouse':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'anchor':'NE','relative':'editor','row':2,'col':20})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':-2,'col':0,'width':1,'height':30,'border':'rounded','title':'a very long title that does not fit','title_pos':'center','footer':'a very long title that does not fit','footer_pos':'right'})
silent call feedkeys("Gdd\<C-E>ggyyp", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
botright split
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'win','row':30,'col':3,'width':3,'height':30,'border':['+','-','+','|'],'footer':'a very long title that does not fit','footer_pos':'left','zindex':250,'style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'border':'single'})
let g:w1 = nvim_open_win(0, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'hide':1})
let g:w2 = nvim_open_win(0, 0, {'relative':'editor','row':9,'col':26,'width':10,'height':3,'hide':1})
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd o')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call win_gotoid(g:w1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('edit #')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd t')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('9wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'cursor','row':-2,'col':40,'width':10,'height':5,'border':'solid','title':[['Ti','Search'],['tle']],'title_pos':'left'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':21,'col':90,'width':1,'height':3,'anchor':'NE','border':'rounded','footer':[['Ti','Search'],['tle']],'footer_pos':'right','focusable':0})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':-2,'col':40,'width':40,'height':30,'border':'double','title':'x','title_pos':'left','style':'minimal'})
let g:w2 = nvim_open_win(0, 0, {'relative':'cursor','row':5,'col':-3,'width':1,'height':3,'border':'none','zindex':60,'focusable':0})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'win','row':21,'col':90,'width':85,'height':8,'border':['','','','|'],'title':[['Ti','Search'],['tle']],'title_pos':'right','footer':'Title'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'cursor','row':-2,'col':70,'width':3,'height':8,'anchor':'SW','border':'rounded'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':'yy'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':'none'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'cursor','row':0,'col':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
split
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':21,'col':70,'width':20,'height':5,'border':'single','footer':[['日本','Error']],'footer_pos':'right','focusable':0})
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'relative':'win','win':-1,'row':0,'col':0})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'anchor':'NE','relative':'editor','row':2,'col':20})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'fixed':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'col':3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'focusable':0})
let g:ev = []
call L(win_getid(), Wins())
call X('new')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd W')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':-2,'col':-3,'width':1,'height':30,'border':['','=','',''],'title':'x','title_pos':'right','fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'single','footer':'t','footer_pos':'mid'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[['x','Search'],'y']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1.5,'col':2.7,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'_cmdline_offset':4})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'bad'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title_pos':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 'x', {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'cursor','row':2,'col':79,'width':6,'height':8})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'border':'rounded'})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'fixed':1})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'width':-3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'cursor','row':0,'col':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('only!')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('$close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('vsplit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':21,'col':1,'width':20,'height':30})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':2,'col':10,'width':85,'height':2,'border':'solid','title':'x','title_pos':'right','footer':[['Ti','Search'],['tle']],'footer_pos':'center','zindex':250})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'editor','row':30,'col':-3,'width':85,'height':1,'border':'single','title':'Title','title_pos':'right','zindex':1,'style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'cursor','row':1,'col':70,'width':10,'height':30,'border':'double','style':'minimal','focusable':0})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'width':-3})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'mouse':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'bufpos':[0,0]})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'relative':'cursor','row':0,'col':0})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':30,'col':0,'width':1,'height':5,'border':'rounded','title':'x','focusable':0})
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'external':1})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'anchor':'NE','relative':'editor','row':2,'col':20})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'style':'minimal'})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':''})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'win','row':-2,'col':70,'width':20,'height':3,'anchor':'NW','border':'none'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':30,'col':10,'width':3,'height':1,'border':'solid'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'cursor','row':0,'col':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'hide':0})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':'shadow'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'cursor','row':10,'col':40,'width':85,'height':30,'border':[['*','Search'],'~'],'title':'a very long title that does not fit','title_pos':'right'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'cursor','row':21,'col':79,'width':40,'height':3,'focusable':0})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':90,'width':40,'height':3,'anchor':'SW','border':['','=','',''],'footer':'a very long title that does not fit','footer_pos':'left','zindex':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:w2 = nvim_open_win(g:fb, 1, {'relative':'editor','row':9,'col':26,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('quit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('hide')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('vsplit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call nvim_win_set_config(g:w0, {'hide':1})")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'win','row':21,'col':10,'width':3,'height':8,'border':['+','-','+','|'],'footer':'a very long title that does not fit','footer_pos':'center','zindex':150})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'anchor':'SE'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'editor','row':4,'col':6})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'style':'minimal'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'title':'z','title_pos':'center'})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'border':'single'})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'border':'single'})
let g:w2 = nvim_open_win(0, 1, {'relative':'editor','row':9,'col':26,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd b')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('3wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('set modified')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd o')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'hide':1})
let g:ev = []
call L(win_getid(), Wins())
call X('call nvim_win_close(1000, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('bnext')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('edit #')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':18,'col':90,'width':10,'height':1,'border':'double','zindex':150,'fixed':1})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':70,'width':40,'height':2,'anchor':'SE','border':'double','title':[['日本','Error']],'footer':[['日本','Error']],'footer_pos':'center'})
let g:w2 = nvim_open_win(0, 1, {'relative':'editor','row':-2,'col':1,'width':40,'height':3,'anchor':'SW','border':['+','-','+','|'],'title':[['日本','Error']],'title_pos':'left','footer':[['日本','Error']],'footer_pos':'right','zindex':250})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':79,'width':85,'height':3,'border':['','=','',''],'title':[['Ti','Search'],['tle']]})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'bufpos':[0,0]})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'width':-3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':'z','title_pos':'center'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':['x',['y','Search']]})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':10,'width':10,'height':30,'anchor':'SW','border':'bold','footer':[['Ti','Search'],['tle']],'footer_pos':'center'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'bufpos':[0,0]})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':'none'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'col':3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'editor','row':4,'col':6})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'editor','row':9,'col':26,'width':10,'height':3,'hide':1})
let g:ev = []
call L(win_getid(), Wins())
call X('call win_gotoid(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd o')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd t')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'win','row':5,'col':-3,'width':3,'height':8,'anchor':'NE','border':'shadow','title':'x','title_pos':'center','zindex':150})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'mouse':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'border':'shadow'})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'width':-3})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':'z','title_pos':'center'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':10,'width':1,'height':2,'border':'shadow','zindex':250,'style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'cursor','row':1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'focusable':0,'mouse':1,'hide':1,'fixed':1,'zindex':7})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[['x','Search'],'y']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','bufpos':[1],'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1.5,'col':2.7,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':'t'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, [], {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'win','row':-2,'col':10,'width':1,'height':30,'border':'double','footer':'x'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':-3,'width':6,'height':30,'border':['','','','|'],'focusable':0,'fixed':1})
let g:w2 = nvim_open_win(0, 1, {'relative':'cursor','row':-2,'col':90,'width':85,'height':30,'border':'rounded','title':[['Ti','Search'],['tle']],'title_pos':'center','focusable':0})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':3,'width':85,'height':5,'border':['','=','',''],'title':'a very long title that does not fit'})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':2,'col':10,'width':85,'height':8,'border':[['*','Search'],'~'],'title':'Title','title_pos':'right','footer':'Title','footer_pos':'right','zindex':1})
let g:w2 = nvim_open_win(0, 0, {'relative':'editor','row':30,'col':70,'width':85,'height':2,'anchor':'SW','border':'double'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':0,'col':40,'width':3,'height':3,'border':'rounded','footer':'Title','footer_pos':'right'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 1, {'relative':'cursor','row':5,'col':-3,'width':3,'height':8,'border':['+','-','+','|'],'style':'minimal'})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'cursor','row':21,'col':79,'width':6,'height':30,'anchor':'NE','border':'rounded'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':0,'width':20,'height':5,'anchor':'SE','border':'double','zindex':40,'focusable':0,'fixed':1})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'bufpos':[0,0]})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'relative':'cursor','row':0,'col':0})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':18,'col':70,'width':85,'height':8,'border':'double','zindex':50,'style':'minimal'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'win','win':-1,'row':0,'col':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'mouse':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'external':1})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'win','row':1,'col':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'footer_pos':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['ab']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'bufpos':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'single','title':'t','title_pos':'x'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'split':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, 3)")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':30,'col':90,'width':6,'height':2,'border':'none','footer':[['Ti','Search'],['tle']]})
let g:w1 = nvim_open_win(0, 1, {'relative':'editor','row':1,'col':3,'width':85,'height':1,'border':'none'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':18,'col':10,'width':85,'height':2,'border':['','=','',''],'zindex':250,'fixed':1})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':''})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'width':5})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'title':'z','title_pos':'center'})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'win','row':1,'col':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[1]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['ab']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'external':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'foo':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'vertical':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 'x', {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'cursor','row':10,'col':1,'width':40,'height':5,'anchor':'SW','border':'solid','fixed':1})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'win','row':0,'col':1,'width':20,'height':30,'border':['','','','|'],'title':'Title','title_pos':'left','focusable':0})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':30,'col':3,'width':1,'height':5,'border':'single','focusable':0})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'win','row':0,'col':79,'width':85,'height':5,'anchor':'NW','border':'none'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'hide':1})
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w1, 1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd W')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call nvim_win_set_config(g:w1, {'focusable':0})")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('quit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':0,'width':1,'height':30,'anchor':'NW','border':'single','zindex':1})
let g:w1 = nvim_open_win(0, 1, {'relative':'editor','row':2,'col':10,'width':40,'height':30,'anchor':'SW','border':'rounded','title':[['Ti','Search'],['tle']],'title_pos':'right'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'win','row':-2,'col':0,'width':1,'height':5,'border':'solid','zindex':150})
let g:w1 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':1,'width':40,'height':3,'anchor':'NW','border':'double','title':'x','title_pos':'left','footer':[['日本','Error']]})
let g:w2 = nvim_open_win(g:fb, 1, {'relative':'editor','row':0,'col':79,'width':85,'height':5,'border':'rounded','footer':'Title','footer_pos':'center','style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'cursor','row':5,'col':0,'width':20,'height':8,'anchor':'SE','border':'solid'})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'noautocmd':1})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'win','win':-1,'row':0,'col':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'mouse':0})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':-2,'col':40,'width':1,'height':30,'anchor':'SW','border':'single'})
silent call feedkeys("\<C-D>ihello\<Esc>A more\<Esc>", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X("call setline(1, 'changed')")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call win_gotoid(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd b')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':'t'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title_pos':'left'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'none','title':'t','title_pos':'right'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[['x','Search'],'y']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','col':1,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'tabline','row':1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 1, {'relative':'editor','row':0,'col':0,'width':1,'height':1})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'win','bufpos':[1],'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'bad'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['ab']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':[[1]]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1.5,'col':2.7,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(99, 0, {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':1,'width':1,'height':8,'border':'bold','zindex':60})
silent call feedkeys("\<C-D>ihello\<Esc>jjj", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':3,'width':85,'height':30,'border':'shadow','footer':'Title','footer_pos':'left'})
let g:w1 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':40,'width':3,'height':5,'border':[['*','Search'],'~'],'title':[['Ti','Search'],['tle']],'title_pos':'left','footer':[['Ti','Search'],['tle']],'footer_pos':'right','zindex':60})
let g:w2 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':10,'width':1,'height':5,'anchor':'SE','border':'solid','footer':'x','focusable':0,'fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(3), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':30,'col':10,'width':85,'height':2,'border':['a','b','c','d','e','f','g','h'],'focusable':0})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'mouse':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'border':['x',['y','Search']]})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'anchor':'NE','relative':'editor','row':2,'col':20})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'width':-3})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'cursor','row':18,'col':3,'width':10,'height':2,'anchor':'NW','border':['+','-','+','|'],'title':'a very long title that does not fit','title_pos':'center','zindex':150,'style':'minimal','focusable':0})
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'win':1000})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(0, {'title':'z','title_pos':'center'})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'width':-3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'title':'yy'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w = nvim_open_win(g:fb, 1, {'relative':'cursor','row':2,'col':-3,'width':6,'height':5,'border':'shadow','footer':[['Ti','Search'],['tle']],'footer_pos':'right','style':'minimal','focusable':0})
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'mouse':0})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'hide':0})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'focusable':0})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'col':3})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call setbufline(g:fb, 1, map(range(1, 30), 'printf("line %d", v:val)'))
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':-3,'width':85,'height':1,'anchor':'SW','border':'double','title':[['Ti','Search'],['tle']],'title_pos':'left','zindex':40})
silent call feedkeys("o\<CR>\<CR>\<CR>new\<Esc>G\<C-E>", "xt")
call L(win_getid(), line('.'), col('.'), line('w0'), line('w$'), getline(1, 4))
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'border':'single'})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd b')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('set modified')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(1000, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(0, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'focusable':0})
let g:w2 = nvim_open_win(0, 0, {'relative':'editor','row':9,'col':26,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call nvim_win_set_config(g:w1, {'focusable':0})")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w1, 1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':'none','title':'t','title_pos':'right'})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'cursor','row':1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'border':['a','b','c']})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'_cmdline_offset':4})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'tabline','row':1,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','bufpos':[1],'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win('x', 0, {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'hide':1})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('hide')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('edit #')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only!')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w1, 1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':-1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','bufpos':[1],'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1.5,'col':2.7,'width':3,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'win','row':0,'col':0,'width':4,'height':1})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':0,'height':2})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':3,'height':2,'title':[3]})")
call T("nvim_win_get_config(winnr('$') > 1 ? win_getid(winnr('$')) : 0)")
call T("nvim_open_win(99, 0, {})")
call L(Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'editor','row':30,'col':-3,'width':1,'height':3,'zindex':1})
let g:w1 = nvim_open_win(0, 1, {'relative':'editor','row':18,'col':70,'width':1,'height':1,'border':'double','title':'Title','style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('2wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(g:w0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(1000, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call win_gotoid(g:w1)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = 0
let g:ev = []
call L(win_getid(), Wins())
call X('wincmd x')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('normal! ix')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd W')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('2wincmd w')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call setline(1, 'changed')")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':0,'width':10,'height':1,'border':'solid','title':'a very long title that does not fit','title_pos':'center','fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':-2,'col':40,'width':10,'height':8,'anchor':'NE','zindex':40})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':70,'width':10,'height':1,'border':'rounded','style':'minimal'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'cursor','row':-2,'col':90,'width':1,'height':3,'anchor':'NE','zindex':50,'fixed':1})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':21,'col':-3,'width':6,'height':1,'border':['','=','',''],'title':'a very long title that does not fit','title_pos':'right','zindex':250})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(2), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'border':'single'})
let g:w2 = nvim_open_win(0, 0, {'relative':'editor','row':9,'col':26,'width':10,'height':3,'focusable':0})
let g:ev = []
call L(win_getid(), Wins())
call X('call nvim_win_close(g:w0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('split')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('close')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_close(0, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X("call nvim_win_set_config(g:w0, {'hide':1})")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'focusable':0})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X("call nvim_win_set_config(g:w1, {'focusable':0})")
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('edit #')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd t')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call win_gotoid(g:w0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':2,'col':-3,'width':40,'height':8,'anchor':'SE','border':'bold','fixed':1})
call L(Info(g:w))
call T("nvim_win_set_config(0, {'title_pos':'left'})")
call T("nvim_win_get_config(0)")
call L(Info(g:w))
call T("nvim_win_set_config(1000, {'relative':'win','win':-1,'row':0,'col':0})")
call T("nvim_win_get_config(1000)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'relative':'editor','row':4,'col':6})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call T("nvim_win_set_config(g:w, {'footer':'f','footer_pos':'right'})")
call T("nvim_win_get_config(g:w)")
call L(Info(g:w))
call L(win_getid(), winline(), wincol())
call L(Wins())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':10,'width':6,'height':1,'border':'none','title':'Title','title_pos':'left'})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(0, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3})
let g:w1 = nvim_open_win(0, 0, {'relative':'editor','row':5,'col':14,'width':10,'height':3,'border':'single'})
let g:w2 = nvim_open_win(0, 0, {'relative':'editor','row':9,'col':26,'width':10,'height':3,'hide':1})
let g:ev = []
call L(win_getid(), Wins())
call X('new')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('split')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('only')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('call nvim_win_hide(0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd x')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':2,'width':10,'height':3,'border':'single'})
let g:w1 = nvim_open_win(0, 1, {'relative':'editor','row':5,'col':14,'width':10,'height':3})
let g:w2 = nvim_open_win(0, 0, {'relative':'editor','row':9,'col':26,'width':10,'height':3})
let g:ev = []
call L(win_getid(), Wins())
call X('call nvim_win_close(1000, 0)')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('vsplit')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd p')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('enew')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call X('wincmd b')
call L(win_getid(), winnr(), winnr('#'), bufnr(), Wins())
call L(g:ev)
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
let g:w0 = nvim_open_win(g:fb, 1, {'relative':'win','row':-2,'col':1,'width':85,'height':2,'zindex':150,'style':'minimal','fixed':1})
call L(win_getid(), winline(), wincol())
call L(Wins())
call L(map(range(1), {_, i -> Info(get(g:, 'w' . i))}))
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
set list
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':-3,'width':1,'height':30,'border':'shadow','title':'a very long title that does not fit','title_pos':'left','footer':'a very long title that does not fit'})
call X('set winhl=Normal:Search')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set nu cul
call X('set winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'EndOfBuffer:')")
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=NormalFloat:Visual')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
set nu cul
call X('setlocal winhl=Visual:Error')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=EndOfBuffer:Normal')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=Visual:Error')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
botright split
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
set nu cul
call X('set winhl=EndOfBuffer:Normal')
call L(&winhl, &l:winhl, &g:winhl)
wincmd w
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set hls | let @/ = 'a'
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':-2,'col':90,'width':6,'height':2,'anchor':'SE','border':'shadow','zindex':40})
call X("call setwinvar(g:w, '&winhl', 'Normal:')")
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'Visual:Error')")
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'Normal:Search')")
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []

let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':30,'col':70,'width':6,'height':30,'border':['a','b','c','d','e','f','g','h'],'title':'a very long title that does not fit','footer':'x','footer_pos':'right'})
call X("call setwinvar(g:w, '&winhl', 'Normal:Search')")
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=Normal:')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set nu
call X('setglobal winhl=Normal:Search,,LineNr:Error')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
set nu
call X('setlocal winhl=NonText:Error')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=Normal:NoSuchGroup')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
wincmd w
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set list
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':2,'col':1,'width':40,'height':3,'anchor':'NE','border':['','','','|'],'style':'minimal'})
call X('set winhl=Normal:Search,EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'WinSeparator:Error')")
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []

let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':-2,'col':3,'width':20,'height':30,'anchor':'SE','border':'bold','zindex':60,'focusable':0})
call X('setglobal winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=EndOfBuffer:Normal')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set hls | let @/ = 'a'
call X('set winhl=Folded:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'Normal:')")
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=Normal:Se\\ arch')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set list
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':0,'col':79,'width':10,'height':5,'border':'rounded','title':[['Ti','Search'],['tle']],'title_pos':'right'})
call X('setlocal winhl=LineNr:Error,CursorLineNr:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set nu cul
call X('setlocal winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
set nu cul
call X('setglobal winhl=Normal:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=Normal:NoSuchGroup')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'NonText:Error')")
call L(&winhl, &l:winhl, &g:winhl)
split
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set hls | let @/ = 'a'
call X('set winhl=Visual:Error')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []

let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':3,'width':6,'height':1,'anchor':'SE','border':'none','style':'minimal'})
call X("call setwinvar(g:w, '&winhl', 'Normal:Search')")
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'Normal:Se arch')")
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=WinSeparator:Error')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set nu cul
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':2,'col':40,'width':1,'height':2,'anchor':'SE','border':'bold'})
call X('set winhl=WinSeparator:Error')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []

let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':21,'col':1,'width':1,'height':30,'border':'shadow','title':[['日本','Error']],'title_pos':'left'})
call X('setglobal winhl=Normal:Search,')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=Normal:Search,EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set list
call X('set winhl=EndOfBuffer:Normal')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=Normal:Search,')
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
botright split
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []

let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':10,'col':1,'width':40,'height':2,'border':'shadow','zindex':60})
call X('set winhl=NonText:Error')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=Normal:Se\\ arch')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []

call X('setglobal winhl=Search:IncSearch')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=Normal')
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
set nu cul
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':-2,'col':90,'width':6,'height':8,'anchor':'NE','border':'single'})
call X('set winhl=Search:IncSearch')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
botright split
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []

let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':21,'col':40,'width':1,'height':5,'anchor':'SE','border':'none','title':[['日本','Error']],'title_pos':'right'})
call X('setlocal winhl=Normal:NoSuchGroup')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Normal:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=Normal:Search,')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
botright split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
set list
call X('setlocal winhl=Folded:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'LineNr:Error,CursorLineNr:Search')")
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set nu cul
call X('setlocal winhl=Search:IncSearch')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set hls | let @/ = 'a'
call X('set winhl=NonText:Error')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=')
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []

call X('setlocal winhl=Normal:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'a:b:c')")
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'EndOfBuffer:')")
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []

let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':18,'col':40,'width':85,'height':1,'border':'solid'})
call X('set winhl=')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []

call X('set winhl=WinSeparator:Error')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=Search:IncSearch')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Normal:Search,')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set hls | let @/ = 'a'
call X('setglobal winhl=:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'EndOfBuffer:Normal')")
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'Normal:Search,,LineNr:Error')")
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
set nu
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':2,'col':3,'width':1,'height':5,'border':['a','b','c','d','e','f','g','h'],'footer':[['日本','Error']],'footer_pos':'left'})
call X("call setwinvar(g:w, '&winhl', 'Visual:Error')")
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'Normal:Search,EndOfBuffer:')")
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set nu cul
call X('set winhl=Normal:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'a:b:c')")
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
set nu cul
call X('set winhl=WinSeparator:Error')
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split | vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set nu cul
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':21,'col':79,'width':6,'height':3,'border':'none','title':'a very long title that does not fit','title_pos':'left'})
call X('set winhl=LineNr:Error,CursorLineNr:Search')
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []

let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':30,'col':3,'width':40,'height':30,'border':'shadow','title':'a very long title that does not fit','title_pos':'left','footer':'a very long title that does not fit','footer_pos':'center'})
call X("call setwinvar(g:w, '&winhl', 'NormalFloat:Visual')")
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
set list
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':1,'col':70,'width':10,'height':2,'anchor':'NW','border':'bold','title':'x','zindex':1,'style':'minimal'})
call X('set winhl=Search:IncSearch')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Normal:Search,EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
split
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []

let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':3,'width':40,'height':2,'anchor':'NW','zindex':1,'style':'minimal'})
call X("call setwinvar(g:w, '&winhl', 'Normal:Search')")
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=Normal')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=NormalFloat:Visual')
call L(&winhl, &l:winhl, &g:winhl)
wincmd w
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []

let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':30,'col':79,'width':20,'height':2,'border':'bold','title':'Title'})
call X('setglobal winhl=Visual:Error')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'NormalFloat:Visual')")
call L(&winhl, &l:winhl, &g:winhl)
wincmd w
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set nu cul
call X('setglobal winhl=Normal')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=Normal:Search,EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []

let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':10,'col':90,'width':6,'height':30,'border':'bold','zindex':250})
call X("call setwinvar(g:w, '&winhl', 'a:b:c')")
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=NonText:Error')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set nu
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':79,'width':1,'height':3,'border':[['*','Search'],'~'],'zindex':60})
call X('setglobal winhl=Normal:Se\\ arch')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []

let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':18,'col':1,'width':20,'height':5,'border':['+','-','+','|'],'title':'x','title_pos':'right','footer':'a very long title that does not fit','footer_pos':'left','zindex':60})
call X("call setwinvar(g:w, '&winhl', 'Normal:Search')")
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Normal:Search,')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set list
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':90,'width':85,'height':8,'style':'minimal'})
call X('setglobal winhl=')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Search:IncSearch')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=Normal:Search,,LineNr:Error')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set nu cul
call X('setglobal winhl=Normal')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'LineNr:Error,CursorLineNr:Search')")
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Search:IncSearch')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []

let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':1,'col':40,'width':85,'height':1,'border':'none','title':[['Ti','Search'],['tle']],'title_pos':'left'})
call X('setglobal winhl=Normal:Search,EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set nu cul
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':-2,'col':10,'width':3,'height':8,'zindex':150})
call X('setlocal winhl=Normal:Search,EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set hls | let @/ = 'a'
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':18,'col':70,'width':10,'height':30,'anchor':'SW','border':['','=','',''],'footer':'a very long title that does not fit','footer_pos':'center'})
call X('setlocal winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=Search:IncSearch')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=WinSeparator:Error')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set nu
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':-2,'col':79,'width':40,'height':5,'anchor':'NW','border':'double','zindex':60})
call X('setglobal winhl=')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=NormalFloat:Visual')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=LineNr:Error,CursorLineNr:Search')
call L(&winhl, &l:winhl, &g:winhl)
wincmd w
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set nu cul
call X('setlocal winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []

let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':21,'col':70,'width':40,'height':1,'border':['a','b','c','d','e','f','g','h'],'footer':'a very long title that does not fit','footer_pos':'left','focusable':0})
call X('setglobal winhl=Normal:')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'a:b:c')")
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Normal:Search')
call L(&winhl, &l:winhl, &g:winhl)
split
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set hls | let @/ = 'a'
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':21,'col':-3,'width':85,'height':30,'anchor':'NE'})
call X('setlocal winhl=Normal:Search,')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Search:IncSearch')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set nu cul
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':1,'width':20,'height':3,'anchor':'SW','focusable':0})
call X('setlocal winhl=NormalFloat:Visual')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set nu cul
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':-2,'col':1,'width':20,'height':8,'border':['+','-','+','|'],'style':'minimal'})
call X('setglobal winhl=EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Normal:Search')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []

let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':-2,'col':40,'width':10,'height':1,'border':[['*','Search'],'~'],'title':'a very long title that does not fit','footer':'x','footer_pos':'right','zindex':250,'style':'minimal'})
call X('setglobal winhl=NormalFloat:Visual')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set nu
call X('set winhl=Normal:Se\\ arch')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []

let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':1,'width':6,'height':5,'border':'none','title':'x','title_pos':'right','footer':'Title','footer_pos':'center'})
call X('set winhl=Folded:Search')
call L(&winhl, &l:winhl, &g:winhl)
wincmd w
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []

call X('set winhl=Normal:Search,,LineNr:Error')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set hls | let @/ = 'a'
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':30,'col':-3,'width':85,'height':3,'border':['+','-','+','|'],'footer':'Title'})
call X('setlocal winhl=Normal:NoSuchGroup')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=EndOfBuffer:Normal')
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
set nu cul
call X('set winhl=:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=Normal:Search,EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'Folded:Search')")
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []

call X('set winhl=Normal:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=WinSeparator:Error')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Normal:NoSuchGroup')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set list
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':2,'col':-3,'width':20,'height':2,'border':'shadow','title':'Title','title_pos':'right','footer':[['Ti','Search'],['tle']],'style':'minimal'})
call X('setglobal winhl=EndOfBuffer:Normal')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Normal:Search,EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
wincmd w
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []

call X('setlocal winhl=Normal:Se\\ arch')
call L(&winhl, &l:winhl, &g:winhl)
split
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
set list
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':90,'width':3,'height':3,'anchor':'NW','border':[['*','Search'],'~'],'title':[['日本','Error']],'title_pos':'center','zindex':40})
call X('setglobal winhl=EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
split
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
set hls | let @/ = 'a'
call X('setlocal winhl=Search:IncSearch')
call L(&winhl, &l:winhl, &g:winhl)
split
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set list
call X('set winhl=Normal:Search')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []

call X('setglobal winhl=WinSeparator:Error')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set list
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':10,'col':3,'width':1,'height':30,'anchor':'SW','border':['a','b','c','d','e','f','g','h'],'footer':'a very long title that does not fit','fixed':1})
call X('setglobal winhl=NonText:Error')
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []

call X('setglobal winhl=Normal:Search')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set list
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':10,'col':79,'width':10,'height':1,'border':'double'})
call X('set winhl=Normal:Se\\ arch')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=Normal:Search,EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=Search:IncSearch')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
set hls | let @/ = 'a'
call X('set winhl=Normal:NoSuchGroup')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set list
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':2,'col':0,'width':10,'height':5,'border':'double','title':[['Ti','Search'],['tle']],'title_pos':'center','footer':[['Ti','Search'],['tle']],'footer_pos':'left','zindex':40,'style':'minimal','fixed':1})
call X('setlocal winhl=Normal:Search,')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []

let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':21,'col':40,'width':6,'height':3,'border':['a','b','c','d','e','f','g','h'],'footer':[['日本','Error']],'footer_pos':'center','style':'minimal'})
call X("call setwinvar(g:w, '&winhl', 'NonText:Error')")
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Normal')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=Visual:Error')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set nu
call X('set winhl=Normal:Se\\ arch')
call L(&winhl, &l:winhl, &g:winhl)
wincmd w
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
set nu cul
call X('setlocal winhl=EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
set hls | let @/ = 'a'
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':30,'col':70,'width':6,'height':2,'border':'single','title':[['Ti','Search'],['tle']],'footer':'a very long title that does not fit','footer_pos':'right'})
call X('set winhl=LineNr:Error,CursorLineNr:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=Search:IncSearch')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []

let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':10,'col':90,'width':1,'height':1,'anchor':'NE','border':['+','-','+','|'],'footer':'x','footer_pos':'left','zindex':50,'style':'minimal'})
call X("call setwinvar(g:w, '&winhl', 'Normal:NoSuchGroup')")
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=Normal:Search,')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set nu
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':2,'col':79,'width':6,'height':5,'anchor':'SE','border':['+','-','+','|'],'style':'minimal'})
call X("call setwinvar(g:w, '&winhl', 'Visual:Error')")
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', '')")
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=LineNr:Error,CursorLineNr:Search')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
set nu cul
call X('set winhl=NormalFloat:Visual')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=Normal:NoSuchGroup')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
set nu cul
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':2,'col':79,'width':85,'height':1,'zindex':50,'style':'minimal','focusable':0})
call X('set winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
set nu cul
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':18,'col':1,'width':85,'height':3,'anchor':'NW','border':['','=','',''],'title':'a very long title that does not fit','style':'minimal'})
call X('setglobal winhl=Folded:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=NormalFloat:Visual')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
set list
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':5,'col':-3,'width':20,'height':8,'zindex':250})
call X('setlocal winhl=NormalFloat:Visual')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=EndOfBuffer:Normal')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set list
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':18,'col':79,'width':3,'height':2,'border':'double','footer':'Title','footer_pos':'center','style':'minimal'})
call X('setglobal winhl=')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
set nu
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':30,'col':-3,'width':20,'height':1,'border':[['*','Search'],'~'],'style':'minimal'})
call X('set winhl=EndOfBuffer:Normal')
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []

let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':-3,'width':20,'height':1,'anchor':'NW','border':'rounded','fixed':1})
call X("call setwinvar(g:w, '&winhl', 'Normal:Se arch')")
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
set nu cul
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':-2,'col':-3,'width':6,'height':3,'anchor':'NE','border':['a','b','c','d','e','f','g','h'],'style':'minimal','fixed':1})
call X('set winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
wincmd w
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set nu cul
call X('setlocal winhl=Normal:Search')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set nu
call X('set winhl=NormalFloat:Visual')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'WinSeparator:Error')")
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []

let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':18,'col':70,'width':1,'height':2,'anchor':'SW','border':'double','footer':[['日本','Error']],'footer_pos':'right','zindex':40})
call X("call setwinvar(g:w, '&winhl', 'Normal:Search,,LineNr:Error')")
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'NonText:Error')")
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set nu cul
call X('set winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=Search:IncSearch')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
vsplit
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []

let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':1,'width':85,'height':5,'border':'single','focusable':0})
call X('set winhl=Normal')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Visual:Error')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
set list
call X('set winhl=Normal:Search,,LineNr:Error')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=EndOfBuffer:Normal')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set list
call X('setglobal winhl=LineNr:Error,CursorLineNr:Search')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
set nu cul
call X('set winhl=:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=Normal:NoSuchGroup')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set nu cul
call X('setglobal winhl=')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'NonText:Error')")
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set nu
call X('setglobal winhl=WinSeparator:Error')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=WinSeparator:Error')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=LineNr:Error,CursorLineNr:Search')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set nu
call X('setglobal winhl=EndOfBuffer:Normal')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Folded:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=Normal:NoSuchGroup')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set nu
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':30,'col':79,'width':3,'height':30,'anchor':'SW','border':['a','b','c','d','e','f','g','h']})
call X("call setwinvar(g:w, '&winhl', 'Normal:')")
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Normal:Se\\ arch')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', '')")
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set hls | let @/ = 'a'
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':2,'col':3,'width':6,'height':1,'anchor':'NE','border':'single','footer':[['日本','Error']],'zindex':60})
call X('setglobal winhl=Normal:Search,,LineNr:Error')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Normal:Search,')
call L(&winhl, &l:winhl, &g:winhl)
split
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set nu
call X('set winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'Normal:Search,EndOfBuffer:')")
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set list
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':0,'col':90,'width':1,'height':5,'anchor':'SW','border':'double','zindex':40,'focusable':0,'fixed':1})
call X('set winhl=EndOfBuffer:Normal')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=Normal:Se\\ arch')
call L(&winhl, &l:winhl, &g:winhl)
wincmd w
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['one', 'two'])
let g:ev = []
set hls | let @/ = 'a'
call X('setglobal winhl=Visual:Error')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'Visual:Error')")
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=Normal:')
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []

let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':1,'width':85,'height':5,'border':'single','footer':'Title','footer_pos':'left','zindex':50})
call X('set winhl=NonText:Error')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []

call X('setglobal winhl=Normal:NoSuchGroup')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []

call X('set winhl=NormalFloat:Visual')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
split | vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set list
call X('setglobal winhl=Normal:NoSuchGroup')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'a:b:c')")
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=Normal:NoSuchGroup')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
set hls | let @/ = 'a'
call X('setglobal winhl=Folded:Search')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []

let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':10,'col':79,'width':20,'height':1,'anchor':'NE','border':'double'})
call X('set winhl=WinSeparator:Error')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=NonText:Error')
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, [])
let g:ev = []
set nu cul
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':0,'col':1,'width':10,'height':1,'anchor':'SW','border':'none','title':'Title','title_pos':'right'})
call X("call setwinvar(g:w, '&winhl', ':Search')")
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []

call X('set winhl=Normal')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=:Search')
call L(&winhl, &l:winhl, &g:winhl)
split
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set nu
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':30,'col':40,'width':85,'height':1,'anchor':'NE','border':['','','','|'],'title':[['Ti','Search'],['tle']],'title_pos':'right'})
call X('setglobal winhl=Visual:Error')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set nu cul
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':-3,'width':85,'height':5,'border':'bold','title':'Title','title_pos':'right'})
call X('setglobal winhl=Normal:Search,EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Folded:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'EndOfBuffer:Normal')")
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []

let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':5,'col':79,'width':1,'height':1,'anchor':'NW','border':['a','b','c','d','e','f','g','h'],'style':'minimal'})
call X('setlocal winhl=EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["a\tb", "日本語の文", "x"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set nu
call X('setglobal winhl=Normal:Search,EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=Normal:NoSuchGroup')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []

call X('setlocal winhl=Normal:Search,EndOfBuffer:')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=Normal')
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'a:b:c')")
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
normal! G$
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set nu cul
let g:w = nvim_open_win(g:fb, 1, {'relative':'editor','row':2,'col':70,'width':20,'height':5,'border':['a','b','c','d','e','f','g','h'],'footer':[['Ti','Search'],['tle']],'footer_pos':'right'})
call X("call setwinvar(g:w, '&winhl', 'NormalFloat:Visual')")
call L(&winhl, &l:winhl, &g:winhl)
call X("call setwinvar(g:w, '&winhl', 'Normal')")
call L(&winhl, &l:winhl, &g:winhl)
vsplit
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
split
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set list
call X('set winhl=LineNr:Error,CursorLineNr:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=WinSeparator:Error')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=Normal:')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["one two three four five six seven eight nine ten eleven twelve"])
vsplit
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['a', 'b', 'c', 'd', 'e', 'f'])
let g:ev = []
set list
call X('set winhl=Normal:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=Folded:Search')
call L(&winhl, &l:winhl, &g:winhl)
call X('setglobal winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['wide 日本語', "tab\there"])
let g:ev = []
set list
call X('setlocal winhl=')
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=Normal')
call L(&winhl, &l:winhl, &g:winhl)
wincmd w
call L(&winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, [""])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set nu
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':18,'col':40,'width':85,'height':8,'border':['','=','',''],'footer':'Title','footer_pos':'right'})
call X("call setwinvar(g:w, '&winhl', ':Search')")
call L(&winhl, &l:winhl, &g:winhl)
call X('set winhl=EndOfBuffer:Normal')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=a:b:c')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
"---
set nonu noru nosc shm+=I
function! T(e) abort
  try
    let r = eval(a:e)
    call add(g:log, [a:e, '=>', type(r) == v:t_dict ? sort(items(r)) : r])
  catch
    call add(g:log, [a:e, '!!', v:exception])
  endtry
endfunction
function! X(c) abort
  try
    exe a:c
  catch
    call add(g:log, [a:c, '!!', v:exception])
  endtry
endfunction
function! Wins() abort
  return map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winbufnr(v), winwidth(v), winheight(v), win_screenpos(v)]})
endfunction
function! Info(w) abort
  let i = getwininfo(a:w)
  return empty(i) ? [] : map(['winnr', 'winrow', 'wincol', 'width', 'height', 'status_height', 'topline', 'botline', 'textoff'], {_, k -> i[0][k]})
endfunction
let g:ev = []
let g:log = []
function! L(...) abort
  call add(g:log, a:000)
endfunction
function! Out() abort
  for l in g:log
    echo l
  endfor
endfunction
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>") . ":" . expand("<amatch>"))'
endfor
call setline(1, ["alpha", "beta", "gamma", "delta", "epsilon"])
let g:fb = bufadd('fbuf') | call bufload(g:fb) | call setbufline(g:fb, 1, ['abcdefghijklmnopqrstuvwxyz0123456789'])
let g:ev = []
set list
let g:w = nvim_open_win(g:fb, 0, {'relative':'editor','row':0,'col':1,'width':1,'height':8,'border':'single'})
call X('setlocal winhl=WinSeparator:Error')
call L(&winhl, &l:winhl, &g:winhl)
call X('setlocal winhl=NormalFloat:Visual')
call L(&winhl, &l:winhl, &g:winhl)
call L(win_getid(), winline(), wincol())
call Out()
