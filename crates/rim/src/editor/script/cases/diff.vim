function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
echo &diff &dip &dex
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
diffthis
echo &diff &scb &crb &wrap &fdm &fdc &fen &fdl &sbo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set scb wrap fdm=indent fdc=1 nofen fdl=3
diffthis
diffoff
echo &diff &scb &crb &wrap &fdm &fdc &fen &fdl &sbo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
diffthis
set fdm=marker
diffoff
echo &fdm &fen
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
diffthis
diffthis
diffoff
echo &scb &wrap &fdm
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip=filler,context:3,iblank,icase,iwhite,iwhiteall,iwhiteeol,horizontal,closeoff,hiddenoff,foldcolumn:4,followwrap,internal,indent-heuristic,algorithm:patience,inline:word,linematch:10
echo &dip
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip=horizontal,vertical
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip=algorithm:foo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip=inline:foo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip=context:
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip=foo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip=foldcolumn:5
diffthis
echo &fdc
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=followwrap
set nowrap
diffthis
echo &wrap
set wrap
diffoff
echo &wrap
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
diffupdate
diffget
diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
diffthis
diffget
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
diffthis
new
diffthis
diffget 99
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
diffthis
new
diffthis
new
diffget 1
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
new
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
vnew
call setline(1, ['zero', 'one', 'two', 'three', 'four', 'five', 'seven', 'eight', 'nine', 'ten'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, [])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, [])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! gg]c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! gg2]c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! G[c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! G3[c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! gg99]c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! 2Gdo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! 2Gdp
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! 4Gdo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! Gdo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
%diffget
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
%diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
2,6diffget
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
3,4diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
vnew
call setline(1, ['zero', 'one', 'two', 'three', 'four', 'five', 'seven', 'eight', 'nine', 'ten'])
diffthis
diffget
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
vnew
call setline(1, ['zero', 'one', 'two', 'three', 'four', 'five', 'seven', 'eight', 'nine', 'ten'])
diffthis
diffget 1
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
vnew
call setline(1, ['zero', 'one', 'two', 'three', 'four', 'five', 'seven', 'eight', 'nine', 'ten'])
diffthis
diffput 2
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! 3Gdd
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! 3Goinserted
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! ggOtop
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! 2GccTWO
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! 2GccTWO
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! Gdd
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! ggdG
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! 2Gdo
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
diffoff
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
diffoff!
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
wincmd w
diffoff
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
quit
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip-=closeoff
quit
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
hide
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=hiddenoff
hide
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip-=filler
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip=internal,filler,context:1
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=icase
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=iwhite
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=iblank
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=inline:simple
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=inline:none
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=inline:word
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip-=linematch:40
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=algorithm:histogram
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! 8G
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! 8Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
exe "normal! 5\<C-E>"
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set nodiff
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
wincmd w
set nodiff
wincmd w
set diff
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffsplit
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
set dip+=vertical
diffsplit
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
enew
echo &diff
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abc def ghi'])
diffthis
vnew
call setline(1, ['abc xyz ghi'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abc def ghi'])
diffthis
vnew
call setline(1, ['abc xyz ghi'])
diffthis
set dip+=inline:word
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abc def ghi'])
diffthis
vnew
call setline(1, ['abc xyz ghi'])
diffthis
set dip+=inline:simple
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abc def ghi'])
diffthis
vnew
call setline(1, ['abc def ghi jkl'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo bar', 'x'])
diffthis
vnew
call setline(1, ['foo  bar', 'x'])
diffthis
set dip+=iwhite
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo bar   ', 'x'])
diffthis
vnew
call setline(1, ['foo bar', 'x'])
diffthis
set dip+=iwhiteeol
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo bar', 'x'])
diffthis
vnew
call setline(1, ['foobar', 'x'])
diffthis
set dip+=iwhiteall
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['Foo', 'x'])
diffthis
vnew
call setline(1, ['foo', 'x'])
diffthis
set dip+=icase
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['héllo wörld'])
diffthis
vnew
call setline(1, ['hello world'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a', 'b', 'c', 'd', 'e', 'f'])
diffthis
vnew
call setline(1, ['a', 'B', 'c', 'D', 'e', 'F'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a', '', 'b'])
diffthis
vnew
call setline(1, ['a', 'b'])
diffthis
set dip+=iblank
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dia=1,/x/,$+1,'a,.-1,?y?+2,\/,\&
echo &dia
setlocal dia=3
echo &l:dia &g:dia
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dia=,1
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dia=1,,2
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dia=%
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dia=\x
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dia=1x
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dia=1,
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dia='
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dia=1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dia=1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20
echo &dia
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dia=99999999999
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dia=.+2147483647
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dia=5+2147483646
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! 5G
set dia=.+2147483642
echo &dia
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! 4G
set dia=.+2147483642
echo &dia
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! 5G
set dia=+2147483642
echo &dia
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dia=$+2147483637
echo &dia
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dia=$+2147483636
echo &dia
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! 5G
wincmd w
normal! 1G
call setbufvar(winbufnr(winnr('#')), '&dia', '.+2147483642')
echo getbufvar(winbufnr(winnr('#')), '&dia')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! 5G
wincmd w
normal! 1G
call setbufvar(winbufnr(winnr('#')), '&dia', '.+2147483641')
echo getbufvar(winbufnr(winnr('#')), '&dia')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! 5G
badd zz
call setbufvar('zz', '&dia', '.+2147483646')
echo getbufvar('zz', '&dia')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
normal! 5G
badd zz
call setbufvar('zz', '&dia', '.+2147483645')
echo getbufvar('zz', '&dia')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor
set dia=/five/
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor
set dia=/five/,/eight/
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dia=/five/
set dip+=anchor
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor
setlocal dia=7
wincmd w
setlocal dia=5
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor
setlocal dia=7,3
wincmd w
setlocal dia=5
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor
setlocal dia=7
wincmd w
setlocal dia=5
set dip-=anchor
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor
set dia=/zzz/
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor
set dia=99
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor
set dia=$+1
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor
set dia=1
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor
normal! 4G
wincmd w
normal! 6G
set dia=.
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor
normal! 4Gma
wincmd w
normal! 6Gma
set dia='a
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor
set dia='z
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
let @/ = 'one'
set hls
nohlsearch
set dip+=anchor
set dia=/five/
echo @/ v:hlsearch v:searchforward
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor
set dia=/five/
normal! 2G]c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor
set dia=/five/
%diffget
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor
set dia=/five/
normal! 3Gdd
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
vnew
call setline(1, ['zero', 'one', 'two', 'three', 'four', 'five', 'seven', 'eight', 'nine', 'ten'])
diffthis
set dip+=anchor
set dia=/seven/
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor,linematch:30
set dia=/five/
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip-=closeoff dip-=hiddenoff dip+=anchor
hide
set dia=1
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip+=anchor
set dia=/five/
echo diff_filler(4) diff_filler(5)
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip-=internal
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
new
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip-=internal dip+=iwhite,icase
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
vnew
call setline(1, ['zero', 'one', 'two', 'three', 'four', 'five', 'seven', 'eight', 'nine', 'ten'])
diffthis
set dip-=internal
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, [])
diffthis
set dip-=internal
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip-=internal
normal! 2Gdo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
set dip-=internal
set dip+=anchor
set dia=/five/
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
function! MyDiff()
  call system('diff -a ' . v:fname_in . ' ' . v:fname_new . ' > ' . v:fname_out)
endfunction
set diffexpr=MyDiff()
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
echo v:fname_in v:fname_new v:fname_out
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
function! MyDiff()
  call system('diff -U0 ' . v:fname_in . ' ' . v:fname_new . ' > ' . v:fname_out)
endfunction
set diffexpr=MyDiff()
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
vnew
call setline(1, ['zero', 'one', 'two', 'three', 'four', 'five', 'seven', 'eight', 'nine', 'ten'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
function! MyDiff()
endfunction
set diffexpr=MyDiff()
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set diffexpr=Nope()
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
let g:n = []
au FilterWritePre * call add(g:n, [expand('<abuf>'), &ff])
au FilterWritePost * call add(g:n, 'post')
set dip-=internal
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
echo g:n
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
let g:n = 0
au FilterWritePre * let g:n += 1
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
echo g:n
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=internal
set lines=30 columns=100
call setline(1, ['a', 'b'])
diffthis
vnew
call setline(1, ['a', 'b'])
diffthis
set noeol nofixeol
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
echo &srr
set dip-=internal srr=>%s
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=internal srr=>
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=internal srr=>%s\ 2>&1\ #%%
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
diffthis
vnew
call setline(1, ['one', 'TWO', 'three', 'five', 'six', 'six and a half', 'seven', 'eight', 'nine', 'ten', 'eleven'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
call writefile(['#!/bin/sh', 'shift', 'exec sh -c "$1" >/dev/null 2>&1'], 'q.sh')
call setfperm('q.sh', 'rwxr-xr-x')
let &shell = getcwd() . '/q.sh'
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
file a.txt
call writefile(['--- a', '+++ b', '@@ -2 +2 @@', '-two', '+TWO', '@@ -9,0 +10 @@', '+added'], 'p.diff')
diffpatch p.diff
echo bufname() winnr('$') &diff &l:fdm getline(1, '$')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
call writefile(['#!/bin/sh', 'shift', 'exec sh -c "$1" >/dev/null 2>&1'], 'q.sh')
call setfperm('q.sh', 'rwxr-xr-x')
let &shell = getcwd() . '/q.sh'
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
call writefile(['--- a', '+++ b', '@@ -2 +2 @@', '-two', '+TWO', '@@ -9,0 +10 @@', '+added'], 'p.diff')
diffpatch p.diff
echo bufname() =~ '^/' winnr('$')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
call writefile(['#!/bin/sh', 'shift', 'exec sh -c "$1" >/dev/null 2>&1'], 'q.sh')
call setfperm('q.sh', 'rwxr-xr-x')
let &shell = getcwd() . '/q.sh'
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
file a.txt
set dip+=vertical
call writefile(['--- a', '+++ b', '@@ -2 +2 @@', '-two', '+TWO', '@@ -9,0 +10 @@', '+added'], 'p.diff')
diffpatch p.diff
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
call writefile(['#!/bin/sh', 'shift', 'exec sh -c "$1" >/dev/null 2>&1'], 'q.sh')
call setfperm('q.sh', 'rwxr-xr-x')
let &shell = getcwd() . '/q.sh'
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
file a.txt
diffpatch nothere.diff
echo winnr('$')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
call writefile(['#!/bin/sh', 'shift', 'exec sh -c "$1" >/dev/null 2>&1'], 'q.sh')
call setfperm('q.sh', 'rwxr-xr-x')
let &shell = getcwd() . '/q.sh'
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
set nomodifiable
call writefile(['--- a', '+++ b', '@@ -2 +2 @@', '-two', '+TWO', '@@ -9,0 +10 @@', '+added'], 'p.diff')
diffpatch p.diff
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
call writefile(['#!/bin/sh', 'shift', 'exec sh -c "$1" >/dev/null 2>&1'], 'q.sh')
call setfperm('q.sh', 'rwxr-xr-x')
let &shell = getcwd() . '/q.sh'
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
file a.txt
call writefile(['--- a', '+++ b', '@@ -2 +2 @@', '-two', '+TWO', '@@ -9,0 +10 @@', '+added'], 'p.diff')
function! MyPatch()
  call writefile(readfile(v:fname_in) + [fnamemodify(v:fname_diff, ':t')], v:fname_out)
endfunction
set patchexpr=MyPatch()
diffpatch p.diff
echo v:fname_diff getline(1, '$')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
call writefile(['#!/bin/sh', 'shift', 'exec sh -c "$1" >/dev/null 2>&1'], 'q.sh')
call setfperm('q.sh', 'rwxr-xr-x')
let &shell = getcwd() . '/q.sh'
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
file a.txt
function! MyPatch()
endfunction
set patchexpr=MyPatch()
diffpatch p.diff
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
let g:n = []
au FilterWritePre * call add(g:n, [expand('<abuf>'), &ff])
au BufRead * call add(g:n, 'read')
call writefile(['#!/bin/sh', 'shift', 'exec sh -c "$1" >/dev/null 2>&1'], 'q.sh')
call setfperm('q.sh', 'rwxr-xr-x')
let &shell = getcwd() . '/q.sh'
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
file a.txt
set ff=dos
call writefile(['--- a', '+++ b', '@@ -2 +2 @@', '-two', '+TWO', '@@ -9,0 +10 @@', '+added'], 'p.diff')
set patchexpr=writefile(readfile(v:fname_in,'b'),v:fname_out,'b')
diffpatch p.diff
echo g:n &ff
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
call writefile(['#!/bin/sh', 'shift', 'exec sh -c "$1" >/dev/null 2>&1'], 'q.sh')
call setfperm('q.sh', 'rwxr-xr-x')
let &shell = getcwd() . '/q.sh'
set lines=30 columns=100
call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'])
file a.txt
call writefile(['--- a', '+++ b', '@@ -2 +2 @@', '-two', '+TWO', '@@ -9,0 +10 @@', '+added'], 'p.diff')
tab diffpatch p.diff
echo tabpagenr('$')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['baz', 'Foo', 'qux', 'hello', 'héllo', 'hello', 'abc', 'foo bar', 'qux'])
diffthis
vnew
call setline(1, ['héllo', 'baz', 'Foo', 'hello', 'héllo', 'hello', 'foo bar', 'qux'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a c b', 'foo', 'abc', 'foo bar', 'abd', 'foo', 'a b c', 'foo  bar', 'héllo', 'hello'])
diffthis
vnew
call setline(1, ['a c b', '  foo', 'abc', 'abd', 'foo', 'a b c', 'a c b', '', 'hello'])
diffthis
call setline(7, 'a b c')
normal! 11Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['', 'zz', 'hello', 'a b c'])
diffthis
vnew
call setline(1, ['hello', 'bar baz qux', '', 'zz', 'a b c'])
diffthis
normal! 11G2]c
normal! 3G2]c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['hello', 'foo', 'hello', 'bar', ''])
diffthis
new
call setline(1, ['hello', 'a c b', 'bar', 'zz', 'foo  bar'])
diffthis
new
call setline(1, ['abc', 'foo', 'a c b', 'hello', 'bar', 'bar baz qux', ''])
diffthis
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['bar', 'hello', 'bar baz qux', 'zz', 'a c b', 'foo bar'])
diffthis
vnew
call setline(1, ['a c b', 'bar', 'hello', '  foo', 'bar baz qux', 'zz', 'héllo', 'a c b', 'foo bar', 'bar baz qux'])
diffthis
normal! 11Gdo
normal! 1G[c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['Foo', 'foo  bar', 'Foo', 'qux', '  foo', 'bar baz qux', '', 'baz', '  foo', '  foo', 'Foo', 'a b c'])
diffthis
vnew
call setline(1, ['Foo', 'foo  bar', 'Foo', 'qux', '  foo', 'bar baz qux', '', 'baz', '  foo', '  foo', '', 'a b c'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['	baz', 'abd', 'foo bar', 'Foo', 'qux', 'Foo'])
diffthis
new
call setline(1, ['foo  bar', 'foo bar', 'Foo', 'qux', 'abd', 'Foo'])
diffthis
wincmd w
7,11diffput
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:minimal
set lines=30 columns=100
call setline(1, [])
diffthis
vnew
call setline(1, ['x', '  foo'])
diffthis
vnew
call setline(1, ['zz'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abc', '', 'foo', '  foo', 'foo bar', '	baz', 'zz', 'x', '	baz'])
diffthis
vnew
call setline(1, ['abc', 'foo', '  foo', 'foo bar', '	baz', 'zz', 'x', 'hello'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['  foo', '  foo'])
diffthis
vnew
call setline(1, [''])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:simple,iblank
set lines=30 columns=100
call setline(1, [])
diffthis
new
call setline(1, ['zz', 'x', 'baz'])
diffthis
call setline(2, 'bar')
normal! 1Gzt
1,1diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:minimal
set lines=30 columns=100
call setline(1, ['bar', 'foo bar', 'foo  bar', 'zz', 'abd', '  foo', 'qux', 'héllo', '  foo', 'foo  bar', '  foo', 'qux'])
diffthis
vnew
call setline(1, ['bar', 'foo bar', 'foo  bar', 'zz', 'a c b', '  foo', 'a c b', '  foo', 'foo  bar', '  foo', 'qux'])
diffthis
diffupdate
normal! 7GOy
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:minimal,inline:simple,icase
set lines=30 columns=100
call setline(1, ['baz'])
diffthis
vnew
call setline(1, [])
diffthis
vnew
call setline(1, [])
diffthis
wincmd w
normal! 10Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['	baz', 'qux', 'a c b'])
diffthis
vnew
call setline(1, ['foo', 'qux', 'a c b', 'a c b'])
diffthis
undo
call setline(2, 'a b c')
normal! 6Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:patience,iwhiteeol
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['  foo', '  foo', 'x', 'x', '	baz', '', 'qux', 'a b c'])
diffthis
new
call setline(1, ['  foo', 'x', '	baz', '', 'qux', 'foo bar'])
diffthis
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['héllo', 'abd', 'a c b', 'Foo', 'a c b', 'héllo', 'a c b', 'héllo', 'foo', 'abc'])
diffthis
vnew
call setline(1, ['héllo', 'abd', 'a c b', 'Foo', 'a c b', 'héllo', 'foo', 'abc'])
diffthis
3,5diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abc', '  foo', 'baz', 'foo  bar', 'hello', 'foo', '  foo', 'a b c', '	baz'])
diffthis
vnew
call setline(1, ['abc', '  foo', 'baz', 'abd', 'foo  bar', 'hello', 'foo', '  foo', '	baz'])
diffthis
vnew
call setline(1, ['abc', '  foo', 'baz', 'foo  bar', 'hello', 'foo', '  foo', 'a b c', '	baz'])
diffthis
wincmd w
normal! 4Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['', 'a c b', 'bar baz qux', '  foo'])
diffthis
vnew
call setline(1, ['hello', 'a c b', 'bar baz qux', 'a b c'])
diffthis
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:none,iwhiteeol
set lines=30 columns=100
call setline(1, ['baz', 'Foo', 'qux', 'Foo', 'baz', 'x', 'baz', 'héllo'])
diffthis
vnew
call setline(1, ['baz', 'Foo', 'qux', 'Foo', 'baz', 'x', 'abd', 'héllo'])
diffthis
normal! 10G2]c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, [''])
diffthis
vnew
call setline(1, [])
diffthis
vnew
call setline(1, [])
diffthis
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhite,algorithm:patience,iblank
set lines=30 columns=100
call setline(1, ['qux', 'foo bar', 'zz', 'abc', 'foo bar', ''])
diffthis
vnew
call setline(1, ['qux', 'foo bar', 'zz', 'abc', 'foo bar', ''])
diffthis
vnew
call setline(1, ['qux', 'foo bar', 'zz', 'abc', 'foo bar', ''])
diffthis
normal! 6G2]c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iblank
set lines=30 columns=100
call setline(1, ['a b c', 'bar baz qux', 'a b c', '	baz', 'foo', 'qux'])
diffthis
vnew
call setline(1, ['a b c', 'bar baz qux', 'zz', '', '	baz', 'foo', 'abc', 'qux'])
diffthis
call setline(8, 'a b c')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=linematch:5,context:2
set lines=30 columns=100
call setline(1, ['', '  foo', 'héllo', 'a b c', 'foo bar', 'bar baz qux', 'a b c', 'foo', 'abc', 'zz', 'abd'])
diffthis
vnew
call setline(1, ['', '  foo', 'héllo', 'a b c', 'foo bar', 'bar baz qux', 'a b c', 'foo', 'abc', 'zz', 'zz', 'foo  bar', 'baz'])
diffthis
vnew
call setline(1, ['', '  foo', 'héllo', 'a b c', 'foo', 'bar baz qux', 'Foo', 'foo', 'abc', 'foo', 'x', 'baz'])
diffthis
wincmd w
normal! 8Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:none,iwhite,iwhiteeol
set lines=30 columns=100
call setline(1, ['a b c', 'bar', 'Foo', 'a b c', 'qux', 'zz', 'abd'])
diffthis
new
call setline(1, ['a b c', 'bar', 'Foo', 'a b c', 'qux', 'zz', 'abd'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['Foo', '', 'foo bar', 'a b c', 'foo bar', 'foo  bar', '	baz', 'Foo', 'baz', 'baz'])
diffthis
vnew
call setline(1, ['Foo', '', 'foo bar', 'abc', 'a b c', 'foo bar', 'foo  bar', '	baz', 'Foo', 'Foo', 'bar baz qux'])
diffthis
vnew
call setline(1, ['Foo', '', 'foo bar', 'a b c', 'foo bar', 'foo  bar', '	baz', 'Foo', 'Foo', 'foo'])
diffthis
call setline(4, 'Foo')
wincmd w
3,7diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhiteeol
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['Foo', 'héllo', 'a b c', '  foo', 'x', 'x', 'héllo', 'bar baz qux', ''])
diffthis
new
call setline(1, ['Foo', 'héllo', 'a b c', 'x', 'baz', 'héllo', ''])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar', 'hello', 'a b c', 'héllo', '	baz', 'Foo', 'qux', '  foo', 'qux', 'foo  bar'])
diffthis
vnew
call setline(1, ['bar', 'hello', 'foo  bar', 'a b c', '	baz', 'Foo', 'qux', 'qux', 'foo  bar'])
diffthis
normal! 10Gdd
call setline(2, 'bar')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo', 'hello', '	baz', 'abc', 'zz', '', 'foo bar', 'abc', '  foo', 'x', 'foo', 'foo'])
diffthis
new
call setline(1, ['foo', '	baz', 'abc', 'zz', '', 'foo bar', 'abc', '  foo', 'abc', 'x', 'foo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=linematch:5,algorithm:histogram,iwhiteeol
set lines=30 columns=100
call setline(1, ['x', 'bar', 'Foo', 'qux', 'abd', 'baz', 'foo bar', 'foo'])
diffthis
vnew
call setline(1, ['x', 'bar', 'Foo', 'qux', 'foo  bar', 'baz', '	baz', 'foo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abd', 'a c b', 'foo bar', 'a c b', 'abd', 'baz', 'Foo', 'baz'])
diffthis
vnew
call setline(1, ['abd', 'foo bar', 'a c b', 'baz', 'Foo', 'baz'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:patience
set lines=30 columns=100
call setline(1, ['bar baz qux', 'qux', '	baz', 'bar', 'x', 'a c b', 'bar', 'héllo'])
diffthis
vnew
call setline(1, ['qux', '	baz', 'bar', 'baz', 'foo'])
diffthis
vnew
call setline(1, ['bar baz qux', '', 'Foo', '	baz', 'bar', 'a c b', 'bar', 'héllo'])
diffthis
undo
normal! 10Gccz
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhiteall,iwhite,iblank
set lines=30 columns=100
call setline(1, ['héllo', 'a b c'])
diffthis
vnew
call setline(1, ['abd', 'héllo', '  foo'])
diffthis
normal! 6GOy
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['qux', 'x', '	baz', '	baz', '	baz', 'zz', 'baz', 'héllo'])
diffthis
vnew
call setline(1, ['qux', 'zz', '	baz', '	baz', '	baz', 'abc', 'zz', 'baz', 'héllo'])
diffthis
normal! 12Gzt
6,8diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['héllo', '	baz', 'a c b', 'a b c'])
diffthis
vnew
call setline(1, ['héllo', '	baz', 'a b c'])
diffthis
vnew
call setline(1, ['abd', 'qux'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:patience,inline:word,linematch:5
set lines=30 columns=100
call setline(1, ['  foo', 'a b c', 'abd', 'foo', 'zz', 'bar baz qux', 'hello', '', 'foo  bar', 'foo bar'])
diffthis
vnew
call setline(1, ['  foo', 'a b c', 'abd', 'hello', 'abd', 'a c b', 'zz', 'bar baz qux', 'hello', '', 'foo  bar', 'foo bar'])
diffthis
normal! 8Gdo
wincmd w
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['qux', '', 'a b c', '	baz', 'a c b', 'zz', 'a c b', ''])
diffthis
vnew
call setline(1, ['qux', '', 'a c b', 'a b c', 'a b c', '	baz', 'a c b', 'zz', 'a c b', '', ''])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['zz', 'bar', 'bar baz qux', 'abd', 'abc', '', 'foo', 'baz', 'baz', 'foo', 'abc'])
diffthis
vnew
call setline(1, ['zz', 'bar', 'bar baz qux', 'abd', 'abc', 'hello', 'héllo', 'foo', 'baz', 'baz', 'foo', 'abc'])
diffthis
vnew
call setline(1, ['zz', 'bar', 'bar baz qux', 'abd', 'abc', '', 'foo', 'baz', 'baz', 'foo', 'abc'])
diffthis
normal! 6Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=icase
set lines=30 columns=100
call setline(1, ['', 'abd', 'Foo', 'a b c', '', 'abd', 'Foo', 'abd', '	baz'])
diffthis
vnew
call setline(1, ['', 'abd', 'a b c', '', 'abd', 'abd', '	baz'])
diffthis
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['  foo', 'foo', 'baz', 'abd', 'bar', 'a c b'])
diffthis
vnew
call setline(1, ['  foo', 'foo', 'bar', 'baz', 'abd', 'bar', 'a c b'])
diffthis
normal! 12Gzt
normal! 5G]c
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:word,context:2
set lines=30 columns=100
call setline(1, ['foo bar', 'baz', 'abc', 'qux', 'héllo', '', 'a b c', 'hello', 'abc', 'qux', 'hello', 'qux'])
diffthis
new
call setline(1, ['foo bar', 'baz', 'abc', 'qux', 'héllo', '', 'a b c', 'hello', 'abc', 'qux', 'hello', 'foo bar', 'qux'])
diffthis
call setline(4, '	baz')
call setline(2, 'foo')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['Foo', 'bar', 'a c b', 'héllo', '', 'qux', 'foo  bar', 'a b c', 'Foo', 'Foo', 'foo  bar'])
diffthis
new
call setline(1, ['a c b', 'bar', 'a c b', 'héllo', 'qux', 'foo  bar', 'a b c', 'Foo', 'foo  bar'])
diffthis
wincmd w
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhiteeol
set lines=30 columns=100
call setline(1, ['foo bar', 'hello', 'bar baz qux', 'hello', 'foo  bar', '	baz', '  foo'])
diffthis
vnew
call setline(1, ['foo bar', 'foo bar', 'hello', 'bar baz qux', 'hello', 'foo  bar', 'a c b', 'hello'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['qux', 'foo  bar', 'zz', 'foo bar', 'a b c', 'zz', '', 'abd', '	baz', 'foo'])
diffthis
vnew
call setline(1, ['qux', 'foo  bar', 'zz', 'foo bar', 'a b c', 'zz', '', 'abd', '	baz', 'foo'])
diffthis
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhiteall
set lines=30 columns=100
call setline(1, ['a b c', 'abc', 'foo', 'qux'])
diffthis
vnew
call setline(1, ['Foo', 'zz', 'abc', 'foo', 'qux'])
diffthis
wincmd w
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:simple,context:2
set lines=30 columns=100
call setline(1, [])
diffthis
vnew
call setline(1, [])
diffthis
wincmd w
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:word
set lines=30 columns=100
call setline(1, ['bar baz qux'])
diffthis
vnew
call setline(1, ['', 'a c b'])
diffthis
call setline(5, 'hello')
normal! 12Gdo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhiteeol,algorithm:minimal,icase
set lines=30 columns=100
call setline(1, ['a c b'])
diffthis
new
call setline(1, ['x', '', 'a c b'])
diffthis
normal! 5Gox
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['abc', 'qux', 'x', 'Foo', '', 'foo', 'a c b'])
diffthis
vnew
call setline(1, ['abc', 'qux', 'x', 'Foo', '', 'foo', 'a c b'])
diffthis
vnew
call setline(1, ['qux', 'x', 'Foo', '', 'foo', 'a c b', 'abc', 'abd'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:minimal,inline:simple,inline:none
set lines=30 columns=100
call setline(1, ['zz'])
diffthis
vnew
call setline(1, ['zz', 'a c b'])
diffthis
normal! 6Gdp
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar', '	baz', 'abd', 'bar baz qux', 'Foo', 'bar', 'abd', 'abd', 'abc', 'bar baz qux', '', '	baz'])
diffthis
new
call setline(1, ['bar', '	baz', 'abd', 'a b c', 'Foo', 'abd', 'abd', 'abc', '  foo', '', '	baz'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=linematch:5,algorithm:minimal,icase
set lines=30 columns=100
call setline(1, ['foo bar', 'abc', '  foo', 'abc', 'foo  bar', 'qux', 'foo  bar'])
diffthis
vnew
call setline(1, ['foo bar', 'abc', '  foo', 'abc', 'foo  bar', 'foo  bar', 'hello'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=linematch:5,algorithm:minimal
set lines=30 columns=100
call setline(1, ['x', 'x', 'foo', 'abc'])
diffthis
vnew
call setline(1, ['x', 'héllo', 'x'])
diffthis
vnew
call setline(1, ['Foo', 'x', 'foo', 'abc'])
diffthis
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, [])
diffthis
vnew
call setline(1, ['  foo'])
diffthis
vnew
call setline(1, [])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:patience
set lines=30 columns=100
call setline(1, ['héllo', 'qux', 'zz', 'bar', 'abc', 'baz'])
diffthis
vnew
call setline(1, ['', 'qux', 'zz', 'bar', 'foo  bar', 'abd', 'abc'])
diffthis
call setline(7, 'a c b')
wincmd w
normal! 7Gyyp
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['Foo', 'bar baz qux', 'x', 'Foo', 'zz', 'Foo', '  foo'])
diffthis
vnew
call setline(1, ['Foo', 'x', 'Foo', '	baz'])
diffthis
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['x', 'a c b', 'héllo', 'abc', 'foo bar', 'baz', 'baz', 'x', 'bar'])
diffthis
vnew
call setline(1, ['x', 'a c b', 'héllo', 'abc', 'foo bar', 'baz', 'baz', 'x', 'bar'])
diffthis
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['abc', 'x', ''])
diffthis
vnew
call setline(1, ['abc', 'x', 'bar baz qux'])
diffthis
normal! 9GOy
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['', 'foo bar', 'héllo', 'foo', '', 'zz', 'qux', 'bar baz qux'])
diffthis
vnew
call setline(1, ['foo bar', 'foo', '', 'zz', 'bar baz qux'])
diffthis
4,5diffput
normal! 12Gdp
normal! 7Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['zz', 'Foo', 'foo', 'qux', 'foo bar', 'zz', 'abc', 'hello', 'a c b', 'foo  bar', 'Foo'])
diffthis
new
call setline(1, ['zz', 'Foo', 'foo', 'qux', 'foo bar', 'zz', 'abc', 'hello', 'a c b', 'foo  bar', 'Foo'])
diffthis
call setline(5, 'abd')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:histogram,iwhiteall,inline:simple
set lines=30 columns=100
call setline(1, ['hello', 'qux', 'x', '  foo'])
diffthis
vnew
call setline(1, ['x', 'foo  bar', 'a c b'])
diffthis
vnew
call setline(1, ['hello', 'a b c', 'foo bar', '  foo', 'x', '  foo'])
diffthis
call setline(5, 'hello')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a b c', 'baz', 'zz', 'abc', 'baz', 'abc', 'a b c', 'zz', ''])
diffthis
vnew
call setline(1, ['a c b', 'a b c', 'baz', 'zz', 'abc', 'baz', 'a b c', 'foo', ''])
diffthis
5,5diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:word
set lines=30 columns=100
call setline(1, ['a b c', 'foo', 'zz', 'zz', 'qux', 'bar'])
diffthis
vnew
call setline(1, ['	baz', 'a b c', 'foo', 'zz', 'zz', 'qux', 'bar', 'baz'])
diffthis
vnew
call setline(1, ['a b c', 'foo', 'foo bar', 'a c b', 'bar'])
diffthis
call setline(5, 'bar baz qux')
normal! 2Gdp
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:simple,iblank
set lines=30 columns=100
call setline(1, ['abc', 'a c b', '', 'zz', 'baz', 'baz', '  foo', 'Foo', 'abd', 'baz', 'x', ''])
diffthis
vnew
call setline(1, ['a b c', 'a c b', '', 'a c b', 'zz', 'baz', '  foo', 'Foo', 'abd', 'baz', 'x', ''])
diffthis
normal! 12Gzt
normal! 6G[c
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['zz', 'a b c', 'abd', '  foo', 'foo bar', 'foo  bar', 'qux', 'zz', 'x', 'zz', 'a b c'])
diffthis
vnew
call setline(1, ['zz', 'a b c', 'abd', '  foo', 'foo bar', 'foo  bar', 'qux', 'zz', 'x', 'zz', 'a b c'])
diffthis
call setline(6, 'bar baz qux')
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, [])
diffthis
new
call setline(1, [])
diffthis
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['hello', 'a b c', 'bar baz qux'])
diffthis
vnew
call setline(1, ['foo bar', '', 'hello', 'a b c', 'bar baz qux'])
diffthis
normal! 1Gdo
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=icase,context:2
set lines=30 columns=100
call setline(1, ['zz', '	baz', '	baz', 'baz', 'abd', 'foo bar', 'a b c', 'hello', 'zz', 'a c b', 'a b c'])
diffthis
vnew
call setline(1, ['zz', '	baz', 'Foo', 'baz', 'abd', 'foo bar', 'a b c', 'hello', 'zz', 'a c b', 'a b c', 'héllo'])
diffthis
vnew
call setline(1, ['	baz', '	baz', 'baz', 'foo bar', 'a c b', 'hello', 'zz', 'bar baz qux', 'a b c'])
diffthis
normal! 7Gdd
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo', 'Foo', 'a c b', 'bar', ''])
diffthis
vnew
call setline(1, ['foo bar', 'foo', 'qux', 'bar', ''])
diffthis
call setline(6, 'foo  bar')
normal! 11Gdp
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:word,icase
set lines=30 columns=100
call setline(1, ['', 'abc', 'abd', 'a b c'])
diffthis
vnew
call setline(1, ['foo bar', 'bar', 'abc', 'abd', 'foo  bar'])
diffthis
diffupdate
call setline(1, '')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhite
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['  foo', 'x', 'foo', 'bar baz qux', 'abd', 'a c b', '	baz'])
diffthis
vnew
call setline(1, ['  foo', 'a b c', 'x', 'foo', 'baz', 'bar baz qux', 'abd', 'a c b', 'Foo'])
diffthis
vnew
call setline(1, ['  foo', 'x', 'foo', 'bar baz qux', 'abd', 'a c b', '	baz'])
diffthis
normal! 1Gdo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, [])
diffthis
new
call setline(1, [])
diffthis
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a c b', 'héllo', 'bar'])
diffthis
vnew
call setline(1, ['foo', 'a c b', 'héllo', 'bar', 'baz'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['	baz', 'x', 'baz', 'héllo', 'x', 'foo  bar', 'bar', '', 'bar baz qux', 'bar', 'zz', 'baz'])
diffthis
vnew
call setline(1, ['	baz', 'bar', 'baz', 'x', 'foo  bar', 'bar', '', 'bar baz qux', 'bar', 'zz'])
diffthis
call setline(5, 'a b c')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar', 'Foo', 'foo bar'])
diffthis
new
call setline(1, ['bar', 'Foo', 'foo bar', 'baz'])
diffthis
new
call setline(1, ['foo  bar', 'Foo'])
diffthis
normal! 6Gzt
normal! 6GOy
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['hello', 'a b c', 'foo', 'bar baz qux', 'x', ''])
diffthis
vnew
call setline(1, ['hello', 'a c b', 'a b c', 'foo', 'bar baz qux', 'x', ''])
diffthis
normal! 2G2]c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar baz qux', '	baz', '  foo'])
diffthis
vnew
call setline(1, ['bar baz qux', '	baz', 'héllo', 'baz'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:histogram,context:2
set lines=30 columns=100
call setline(1, ['a c b', 'bar', 'bar', 'foo bar', 'bar baz qux', 'bar baz qux', 'a b c'])
diffthis
vnew
call setline(1, ['a c b', 'bar', 'abc', 'foo bar', 'bar baz qux', '	baz', 'a b c'])
diffthis
normal! 5Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abc', 'foo  bar', 'bar baz qux', 'bar', 'foo  bar', '', 'zz', 'foo', 'foo bar'])
diffthis
vnew
call setline(1, ['abc', 'foo  bar', 'bar baz qux', 'bar', 'foo  bar', '', 'zz', 'foo', 'foo bar'])
diffthis
normal! 4Gdo
normal! 9GJ
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhiteeol,iwhite
set lines=30 columns=100
call setline(1, ['zz', 'a b c', 'hello', '  foo', 'a b c', 'bar baz qux', 'foo bar'])
diffthis
vnew
call setline(1, ['zz', '  foo', 'foo bar', 'bar baz qux', 'foo bar'])
diffthis
vnew
call setline(1, ['zz', 'a b c', 'hello', '  foo', 'a b c', 'bar baz qux', 'foo bar'])
diffthis
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhiteall,algorithm:patience
set lines=30 columns=100
call setline(1, ['héllo'])
diffthis
vnew
call setline(1, ['a c b', 'a c b'])
diffthis
2,5diffput
normal! 2GOy
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=context:2,algorithm:histogram,inline:none
set lines=30 columns=100
call setline(1, ['	baz', 'foo', '  foo', '	baz', 'foo  bar', '	baz', 'Foo', 'Foo', '', 'hello'])
diffthis
vnew
call setline(1, ['qux', 'foo', '  foo', '	baz', '  foo', '	baz', 'Foo', 'Foo', '', 'foo bar', 'hello'])
diffthis
normal! 6Gdd
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a b c', 'zz', 'foo bar', 'abc', 'héllo'])
diffthis
vnew
call setline(1, ['a b c', 'zz', 'foo bar', 'abc', 'foo  bar'])
diffthis
vnew
call setline(1, ['a b c', 'zz', 'foo bar', 'abc', 'héllo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['hello', '	baz', 'a b c', '  foo', 'zz', 'hello', 'abc', 'foo', 'abc'])
diffthis
new
call setline(1, ['hello', '	baz', 'a b c', '  foo', 'zz', 'bar baz qux', 'hello', 'abc', '  foo', 'abc', 'a c b'])
diffthis
new
call setline(1, ['hello', '	baz', '  foo', 'zz', 'hello', 'abc', 'bar baz qux', 'abc'])
diffthis
call setline(3, 'zz')
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=context:2,inline:word,inline:none
set lines=30 columns=100
call setline(1, ['foo  bar', 'bar', 'héllo', '  foo', 'a b c', 'foo bar', 'abc', 'héllo', 'qux'])
diffthis
vnew
call setline(1, ['foo  bar', 'bar', 'a b c', '  foo', 'a b c', 'foo bar', 'abc', 'héllo', 'qux'])
diffthis
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhiteeol,inline:none
set lines=30 columns=100
call setline(1, ['foo bar', '', 'x', 'foo', '	baz', 'qux', 'abd', 'abc', 'a b c'])
diffthis
new
call setline(1, ['foo bar', 'x', 'bar', 'foo', '	baz', 'qux', 'a b c', 'héllo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iblank,inline:word
set lines=30 columns=100
call setline(1, ['héllo', 'hello', 'abc', '', 'bar baz qux', '  foo', 'Foo', '  foo', 'foo'])
diffthis
vnew
call setline(1, ['héllo', 'abc', 'abc', '', 'bar baz qux', '  foo', 'héllo', 'Foo', '  foo', 'foo  bar'])
diffthis
normal! 7GJ
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['x', '	baz', 'x', 'bar baz qux', 'x', 'foo bar', 'foo  bar', 'foo bar'])
diffthis
vnew
call setline(1, ['x', '	baz', 'qux', 'bar baz qux', 'x', 'a c b', 'foo bar', 'bar', 'foo bar'])
diffthis
vnew
call setline(1, ['x', '	baz', 'x', 'bar baz qux', 'x', 'foo bar', 'foo', '', 'foo bar'])
diffthis
normal! 5Gzt
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['héllo', 'x'])
diffthis
vnew
call setline(1, ['x', '	baz'])
diffthis
vnew
call setline(1, ['bar', 'hello'])
diffthis
normal! 1GOy
normal! 10GJ
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iblank,iwhiteall,inline:word
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['', 'foo  bar', '	baz'])
diffthis
vnew
call setline(1, ['', 'foo  bar'])
diffthis
vnew
call setline(1, ['', 'foo  bar'])
diffthis
call setline(2, 'a c b')
normal! 3Gzt
normal! 3Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['	baz', 'a c b', 'a b c', 'Foo', 'foo bar', 'foo bar'])
diffthis
vnew
call setline(1, ['	baz', 'a c b', 'a b c', 'Foo', 'foo bar'])
diffthis
vnew
call setline(1, ['	baz', 'qux', 'a b c', 'Foo', 'foo bar', 'foo bar'])
diffthis
6,10diffget
normal! 3Gdp
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=icase,context:2
set lines=30 columns=100
call setline(1, ['hello', 'zz', 'hello', 'bar', 'baz', 'x', 'a c b', 'hello', 'zz', 'x', 'foo bar'])
diffthis
vnew
call setline(1, ['hello', 'zz', 'hello', 'bar', 'bar baz qux', 'x', 'hello', 'hello', 'zz', 'x', 'foo bar'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, [])
diffthis
vnew
call setline(1, ['qux'])
diffthis
diffupdate
normal! 6G]c
call setline(7, 'abd')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a c b', 'foo bar', 'foo bar', 'baz', 'x'])
diffthis
new
call setline(1, ['a c b', 'foo bar', 'baz', 'x'])
diffthis
new
call setline(1, ['bar', 'a c b', 'foo bar', 'abd', 'baz', 'héllo', 'x'])
diffthis
1,5diffput
normal! 9G]c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iblank
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['qux', 'foo  bar', 'qux', 'abd', 'x'])
diffthis
vnew
call setline(1, ['qux', 'foo  bar', 'qux', 'abd', 'x'])
diffthis
normal! 10G[c
normal! 9G2]c
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['abc', 'a c b', 'abd', 'foo  bar', 'a b c', 'abc', 'hello', '	baz'])
diffthis
vnew
call setline(1, ['abc', 'abd', 'a b c', 'abc', 'qux', 'hello', '	baz'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abd', 'foo  bar', 'baz', '', 'hello', 'bar', 'zz', 'abd'])
diffthis
vnew
call setline(1, ['Foo', 'baz', '', 'hello', 'bar', 'héllo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['  foo', 'héllo', 'héllo', '', 'zz', 'zz', '  foo', '	baz'])
diffthis
vnew
call setline(1, ['  foo', 'héllo', '', '', 'zz', 'zz', 'abd', 'abc'])
diffthis
wincmd w
normal! 9Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['qux', 'a b c'])
diffthis
vnew
call setline(1, ['héllo', 'a b c'])
diffthis
normal! 1G2]c
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:histogram,linematch:5
set lines=30 columns=100
call setline(1, ['baz', 'héllo', '', 'foo', 'Foo', 'a b c', 'foo', 'zz', 'abc'])
diffthis
vnew
call setline(1, ['baz', 'héllo', '', 'foo', 'Foo', 'a b c', 'foo', 'zz', 'abc'])
diffthis
normal! 8G2]c
normal! 11Gdd
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=context:2,algorithm:histogram
set lines=30 columns=100
call setline(1, ['qux', 'bar', 'qux', 'a c b', 'a b c', '', 'foo bar', '  foo', 'a c b'])
diffthis
vnew
call setline(1, ['qux', 'bar', 'qux', 'a b c', '', 'foo bar', '  foo', 'a c b'])
diffthis
4,4diffput
normal! 1G[c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:simple,icase
set lines=30 columns=100
call setline(1, ['abd', 'abd', 'baz', '  foo', 'foo bar', 'bar', 'abd'])
diffthis
vnew
call setline(1, ['abd', 'foo  bar', '  foo', 'foo bar', 'a b c', 'bar', 'abd'])
diffthis
normal! 11G2]c
normal! 5G]c
normal! 12Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhiteall,icase
set lines=30 columns=100
call setline(1, ['x', 'abc', 'bar'])
diffthis
vnew
call setline(1, ['x', 'x', 'abd'])
diffthis
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a c b', 'abd', 'foo', 'abc', 'x', 'abd'])
diffthis
new
call setline(1, ['a c b', 'abd', 'foo', 'x', 'abd'])
diffthis
new
call setline(1, ['foo bar', 'abd', 'a c b', 'foo', 'abc', 'x', 'abd', 'abd'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar baz qux', 'héllo', 'Foo', 'qux', '', 'x', 'baz', 'abd', 'abc', 'foo', 'hello', 'zz'])
diffthis
vnew
call setline(1, ['bar baz qux', 'foo  bar', 'héllo', 'Foo', 'qux', '', 'x', 'bar', 'hello', 'baz', 'abd', 'abc', 'foo', 'foo  bar'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar', 'baz', 'baz', 'bar', 'zz', '', 'bar baz qux', '', 'baz', 'a c b', 'hello', 'bar baz qux'])
diffthis
vnew
call setline(1, ['bar', 'baz', 'bar baz qux', '	baz', 'zz', '', 'bar baz qux', '', 'baz', 'a c b', 'hello', 'bar baz qux'])
diffthis
normal! 5Gyyp
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:word
set lines=30 columns=100
call setline(1, ['', 'zz', 'foo', 'hello', 'Foo', 'foo  bar', 'x', 'foo  bar', '  foo', 'baz', 'Foo'])
diffthis
vnew
call setline(1, ['', 'zz', 'hello', '  foo', 'Foo', 'foo  bar', 'x', 'foo  bar', '  foo', 'baz', 'baz'])
diffthis
normal! 12Gzt
8,10diffget
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo  bar'])
diffthis
vnew
call setline(1, ['foo  bar'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iblank,linematch:5
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['abd', 'a c b', 'qux', 'foo bar', 'foo', 'foo  bar', ''])
diffthis
new
call setline(1, ['abd', 'a c b', 'qux', 'foo bar', '', 'foo', 'foo  bar', ''])
diffthis
normal! 2G]c
undo
normal! 4G2dd
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhite
set lines=30 columns=100
call setline(1, ['foo', 'foo bar', 'x'])
diffthis
vnew
call setline(1, ['foo', 'foo bar'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=linematch:5
set lines=30 columns=100
call setline(1, ['abc', 'foo', 'a c b'])
diffthis
vnew
call setline(1, ['abc', 'foo', 'a c b', 'abc', 'héllo'])
diffthis
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['x', 'foo  bar', '	baz', 'abc', 'bar'])
diffthis
vnew
call setline(1, ['bar', 'foo  bar', '	baz', 'hello'])
diffthis
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:word,iblank,iwhite
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['a b c', 'foo', 'zz', 'Foo'])
diffthis
vnew
call setline(1, ['a b c', 'foo', 'zz', 'Foo', '  foo'])
diffthis
vnew
call setline(1, ['a b c', 'foo', 'zz'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['  foo', 'foo bar', 'zz', 'héllo', 'qux', 'abc', 'foo  bar'])
diffthis
new
call setline(1, ['  foo', 'foo bar', 'zz', 'héllo', 'qux', 'abc', 'foo  bar'])
diffthis
new
call setline(1, ['  foo', 'foo bar', 'zz', 'héllo', 'qux', 'abc', 'foo  bar', 'hello'])
diffthis
normal! 8Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:histogram,inline:none
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['bar baz qux', 'abc', 'zz', 'foo  bar', 'abc', 'qux'])
diffthis
vnew
call setline(1, ['bar baz qux', 'abc', 'zz', 'foo  bar', 'bar baz qux', 'qux'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iblank,iwhite
set lines=30 columns=100
call setline(1, ['bar baz qux', 'a b c', 'baz', '	baz', 'bar', 'Foo', 'zz'])
diffthis
vnew
call setline(1, ['a b c', 'a b c', 'baz', 'hello', 'bar', 'x', '', 'zz'])
diffthis
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhite,iblank
set lines=30 columns=100
call setline(1, ['héllo', 'bar baz qux'])
diffthis
vnew
call setline(1, ['bar', 'zz', 'hello'])
diffthis
normal! 6Gdp
normal! 4Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:none
set lines=30 columns=100
call setline(1, ['bar', 'foo', 'héllo', 'a b c', 'foo bar', 'abc', 'x', '  foo', 'foo  bar', 'baz', 'abc'])
diffthis
vnew
call setline(1, ['bar', 'foo', 'héllo', 'a b c', 'foo bar', 'abc', 'x', '  foo', 'foo  bar', 'baz', 'abc'])
diffthis
normal! 7Gdp
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:patience,linematch:5,context:2
set lines=30 columns=100
call setline(1, ['a b c', 'héllo', 'foo bar', 'bar', 'abc', 'abd', 'abc', 'a b c', 'abd', 'Foo'])
diffthis
vnew
call setline(1, ['baz', 'a b c', 'héllo', 'foo bar', 'bar', 'abc', 'abc', 'a b c', 'abd', 'Foo', 'abd'])
diffthis
diffupdate
wincmd w
normal! 12Gccz
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['abc', '', 'foo  bar', 'bar baz qux', 'a c b', 'a c b', 'a b c', 'foo  bar'])
diffthis
vnew
call setline(1, ['abc', 'foo  bar', 'bar baz qux', 'a c b', 'a c b', 'a b c'])
diffthis
vnew
call setline(1, ['abc', '', 'foo  bar', 'bar baz qux', 'a c b', 'a b c', 'foo  bar'])
diffthis
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=context:2
set lines=30 columns=100
call setline(1, [])
diffthis
vnew
call setline(1, ['a c b'])
diffthis
vnew
call setline(1, ['	baz', 'bar baz qux', 'abc'])
diffthis
normal! 12G2dd
normal! 5Gox
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar baz qux', 'abc', 'baz', 'zz', '	baz'])
diffthis
new
call setline(1, ['bar baz qux', 'x', 'baz', 'foo  bar', '  foo', 'zz', 'qux'])
diffthis
7,10diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['baz', 'foo', 'bar baz qux', 'foo  bar', 'x', 'foo bar', 'abc', 'héllo'])
diffthis
vnew
call setline(1, ['x', 'baz', 'foo', 'bar baz qux', 'foo  bar', 'x', 'baz', '	baz', 'hello', 'héllo'])
diffthis
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=linematch:5
set lines=30 columns=100
call setline(1, ['a c b', 'a b c', 'Foo', 'Foo', 'a c b', 'abc'])
diffthis
new
call setline(1, ['a c b', 'a b c', 'Foo', 'Foo', 'a c b', 'abc'])
diffthis
new
call setline(1, ['héllo', 'baz', 'a b c', 'Foo', 'bar baz qux', 'x', 'abc'])
diffthis
diffupdate
normal! 1Gzt
8,8diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['qux', 'zz', 'foo', 'foo', 'a c b', 'abd', 'bar baz qux', '  foo', 'abc', 'bar', 'x'])
diffthis
vnew
call setline(1, ['qux', 'zz', 'zz', 'foo', 'a c b', 'abd', 'bar baz qux', '  foo', 'abc', 'abd', 'bar', 'x'])
diffthis
vnew
call setline(1, ['abc', 'zz', 'foo', 'foo', 'a c b', 'abd', 'bar baz qux', '  foo', 'abc', 'abd', 'Foo', 'x'])
diffthis
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhite
set lines=30 columns=100
call setline(1, ['zz', 'abc', 'Foo', 'abc', 'hello', 'bar', '', '  foo', 'Foo'])
diffthis
vnew
call setline(1, ['zz', 'qux', 'héllo', 'Foo', 'abc', 'bar', '', '  foo', 'Foo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:minimal
set lines=30 columns=100
call setline(1, ['qux', 'bar', 'Foo', 'abd', 'x', 'bar baz qux', 'qux', 'bar', 'abc'])
diffthis
vnew
call setline(1, ['qux', 'bar', 'Foo', '  foo', 'x', 'bar baz qux', 'qux', '  foo', 'bar', '  foo', 'abc'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhite,context:2,iblank
set lines=30 columns=100
call setline(1, ['héllo'])
diffthis
vnew
call setline(1, ['héllo'])
diffthis
undo
normal! 11Gdp
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:simple
set lines=30 columns=100
call setline(1, ['x', 'a b c', 'a b c', 'foo', 'bar baz qux', 'héllo', 'qux', 'abd', 'x', 'Foo'])
diffthis
vnew
call setline(1, ['x', 'a b c', 'a b c', 'foo', 'bar baz qux', 'héllo', 'qux', 'abd', 'x', 'Foo'])
diffthis
call setline(1, 'foo  bar')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['x', 'abd', '	baz', 'abd', 'héllo'])
diffthis
vnew
call setline(1, ['x', 'abd', '	baz', 'abd', 'héllo'])
diffthis
vnew
call setline(1, ['x', 'abd', 'foo bar', 'héllo'])
diffthis
normal! 1Gccz
normal! 3Gzt
normal! 8Gdd
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['foo  bar'])
diffthis
vnew
call setline(1, ['foo  bar'])
diffthis
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=linematch:5,algorithm:histogram
set lines=30 columns=100
call setline(1, ['	baz', 'bar baz qux', 'Foo', 'zz', 'x'])
diffthis
vnew
call setline(1, ['	baz', 'bar baz qux', 'Foo', 'zz', 'x'])
diffthis
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo  bar', 'baz', 'abd', 'bar baz qux', 'bar baz qux', 'foo bar', 'qux', 'foo', 'abc', '	baz'])
diffthis
vnew
call setline(1, ['foo  bar', 'baz', 'abd', 'bar baz qux', 'bar baz qux', 'foo bar', '	baz', 'qux', 'foo', 'baz', 'Foo'])
diffthis
call setline(5, 'foo')
normal! 9Gdo
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a c b', 'héllo', '', 'abd', 'abc', 'foo', 'baz', 'abc', 'x', 'zz', 'foo bar', 'hello'])
diffthis
vnew
call setline(1, ['a c b', 'héllo', '', 'abd', 'foo', 'baz', 'qux', 'x', 'zz', 'hello', 'hello', 'bar'])
diffthis
undo
normal! 9GOy
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar', '', 'a b c', 'zz'])
diffthis
new
call setline(1, ['bar', '', 'a b c', 'zz'])
diffthis
call setline(8, '  foo')
call setline(7, 'bar')
normal! 4G]c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['', 'bar', 'abd', 'qux', '	baz', 'x', 'foo', 'bar baz qux'])
diffthis
vnew
call setline(1, ['', 'bar', 'abd', 'qux', '	baz', 'x', 'foo', 'abd'])
diffthis
normal! 8Gdo
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['foo bar', 'abd', '', '  foo', 'bar', 'bar', 'hello', 'abc', 'a c b', 'qux', 'abc', ''])
diffthis
vnew
call setline(1, ['foo  bar', 'abd', '', 'zz', '  foo', 'bar', 'bar', 'hello', 'abc', 'a c b', 'zz', 'qux', 'abc', ''])
diffthis
call setline(3, 'foo  bar')
undo
normal! 8Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['abd', 'abc', 'foo bar', 'Foo', 'foo', '', 'bar', 'Foo', 'baz', '  foo', 'Foo', 'héllo'])
diffthis
vnew
call setline(1, ['zz', 'abd', '', 'abc', 'foo bar', 'Foo', 'foo', '', '  foo', 'foo bar', 'baz', 'Foo', 'héllo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo bar', 'baz'])
diffthis
vnew
call setline(1, ['foo bar', 'zz'])
diffthis
call setline(1, 'foo')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:minimal
set lines=30 columns=100
call setline(1, ['  foo', 'bar', 'abc', 'abd', 'foo bar', '  foo', 'foo  bar', 'baz', 'héllo', 'a c b', 'a c b', '	baz'])
diffthis
vnew
call setline(1, ['  foo', 'bar', 'abc', 'a b c', 'bar baz qux', '  foo', 'foo  bar', 'foo  bar', 'baz', 'Foo', 'a c b', 'x', '	baz'])
diffthis
vnew
call setline(1, ['  foo', 'foo bar', 'abc', 'a c b', 'foo bar', '  foo', 'foo  bar', 'baz', 'foo  bar', 'a c b', 'a c b'])
diffthis
wincmd w
wincmd w
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar', 'x', 'hello', 'abd', '', 'bar baz qux', 'abc', 'bar baz qux', 'foo bar', '', 'Foo', 'Foo'])
diffthis
new
call setline(1, ['bar', 'hello', 'abd', '', 'bar baz qux', 'bar', 'abc', 'bar baz qux', 'foo bar', '', 'Foo', 'zz'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo', 'hello', 'abd', 'abd', 'abd'])
diffthis
vnew
call setline(1, ['foo', 'hello', 'abd', 'abd', 'abd'])
diffthis
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['abd', 'abc', 'qux', 'abc', 'bar', 'abd', 'foo bar', 'qux', 'foo  bar'])
diffthis
vnew
call setline(1, ['abd', 'x', 'abc', 'qux', 'abc', 'bar', 'a b c', 'zz', 'qux', 'foo  bar'])
diffthis
normal! 2Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo', 'foo', 'bar baz qux', '', 'foo bar', 'bar', '', 'x'])
diffthis
new
call setline(1, ['foo', 'foo', '', 'foo bar', 'bar', '', 'x'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['  foo', 'abd', 'foo bar', 'abc', 'a c b', 'hello', '  foo', 'baz', 'hello', 'foo  bar', 'foo bar', 'baz'])
diffthis
new
call setline(1, ['  foo', 'bar baz qux', 'zz', 'abd', 'foo bar', 'a c b', 'hello', '  foo', 'baz', 'hello', 'foo  bar', 'foo bar', 'x'])
diffthis
call setline(2, 'abd')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['foo  bar', 'héllo', 'a c b', 'abc', '	baz'])
diffthis
vnew
call setline(1, ['bar baz qux', 'héllo', 'bar', 'héllo', 'zz', 'abc', '	baz'])
diffthis
vnew
call setline(1, ['foo  bar', 'héllo', 'a c b', 'abc', '', '	baz'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo  bar', 'abd', 'a b c', 'foo bar', '', 'hello', 'bar', 'abc', 'foo bar', 'bar'])
diffthis
vnew
call setline(1, ['foo  bar', 'abd', 'a b c', 'foo bar', '', 'hello', 'bar', '	baz', 'abc', 'foo bar', 'foo bar'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['foo', 'a b c'])
diffthis
new
call setline(1, ['a b c', 'abd', 'a c b'])
diffthis
new
call setline(1, ['foo', 'a b c'])
diffthis
6,6diffget
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['  foo', 'héllo', 'x', 'x', 'Foo', 'a b c', 'abc', 'baz', 'a b c', 'qux', 'baz'])
diffthis
vnew
call setline(1, ['  foo', 'héllo', 'x', 'Foo', 'a b c', 'abc', 'foo bar', 'bar baz qux', 'qux', 'baz', '	baz'])
diffthis
vnew
call setline(1, ['	baz', 'héllo', 'x', 'foo bar', 'Foo', 'a b c', 'abc', 'zz', 'baz'])
diffthis
normal! 1Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar baz qux', 'héllo', 'foo bar', 'abc', 'héllo'])
diffthis
vnew
call setline(1, ['bar baz qux', 'héllo', 'foo bar', 'abc', 'héllo'])
diffthis
normal! 11Gdd
normal! 7G]c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=context:2
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['foo  bar', '	baz', '	baz', 'foo bar'])
diffthis
vnew
call setline(1, ['foo  bar', '	baz', '	baz', 'foo bar'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=linematch:5
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['zz', 'a b c', 'Foo', 'baz', 'foo  bar', 'foo', 'x', 'abd', 'bar baz qux', 'Foo', 'hello', 'bar'])
diffthis
vnew
call setline(1, ['zz', 'a b c', 'Foo', 'foo  bar', 'baz', 'foo  bar', 'zz', 'foo', 'x', 'abd', 'bar baz qux', 'Foo', 'hello'])
diffthis
call setline(6, 'baz')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a c b', 'x', 'x', 'abc', 'x', '	baz', 'foo bar', 'x'])
diffthis
new
call setline(1, ['a c b', 'x', 'x', 'abc', 'x', '	baz', 'foo bar', 'x'])
diffthis
normal! 3Gdo
normal! 8G[c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:word,context:2,algorithm:histogram
set lines=30 columns=100
call setline(1, ['x', 'abc', 'abd', 'bar baz qux'])
diffthis
vnew
call setline(1, ['abc', 'abd', '  foo', 'bar baz qux'])
diffthis
vnew
call setline(1, ['abc'])
diffthis
wincmd w
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar baz qux', 'baz', 'qux', 'a c b', 'foo  bar'])
diffthis
vnew
call setline(1, ['bar baz qux', 'baz', 'qux', 'a c b', 'a c b', 'foo  bar'])
diffthis
call setline(3, '  foo')
6,7diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abd', 'foo bar', 'baz', 'baz', 'Foo', '	baz', 'abc'])
diffthis
vnew
call setline(1, ['abd', 'foo bar', 'baz', 'baz', 'Foo', '	baz', 'a b c', 'abc'])
diffthis
diffupdate
normal! 1Gox
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['x', 'foo bar', 'Foo', 'a b c', 'bar', '  foo'])
diffthis
new
call setline(1, ['x', 'héllo', 'Foo', 'a b c', 'bar', 'qux', 'a c b'])
diffthis
undo
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abd', 'x', 'a b c', 'foo  bar', 'abd', 'hello', 'baz', 'zz', 'bar baz qux'])
diffthis
vnew
call setline(1, ['foo bar', 'abd', 'x', 'a b c', 'foo  bar', 'hello', 'a c b', 'baz', 'zz'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:minimal,context:2
set lines=30 columns=100
call setline(1, ['baz', 'foo', 'x', 'a c b', 'Foo', 'foo  bar', 'bar baz qux', '	baz'])
diffthis
vnew
call setline(1, ['a c b', 'baz', 'foo', 'x', 'a c b', 'bar baz qux'])
diffthis
undo
diffupdate
1,1diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['qux', 'foo', 'foo  bar'])
diffthis
vnew
call setline(1, ['qux'])
diffthis
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo'])
diffthis
vnew
call setline(1, ['foo'])
diffthis
vnew
call setline(1, ['  foo'])
diffthis
wincmd w
call setline(1, '')
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['qux', 'zz', 'qux', 'foo bar', 'héllo'])
diffthis
vnew
call setline(1, ['zz', 'abc', 'foo bar', 'héllo', 'x'])
diffthis
vnew
call setline(1, ['qux', 'zz', 'qux', 'foo bar', 'héllo'])
diffthis
normal! 9Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:none,algorithm:minimal
set lines=30 columns=100
call setline(1, ['', '', 'hello', 'x', 'foo', 'héllo', 'abd', 'zz', 'bar baz qux', 'abd'])
diffthis
vnew
call setline(1, ['', '', 'hello', 'Foo', 'x', 'foo', 'héllo', 'zz', 'abd', 'abd'])
diffthis
vnew
call setline(1, ['', '', 'hello', 'x', 'foo', 'héllo', 'abd', 'zz', 'bar baz qux', 'abd'])
diffthis
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iblank,iwhite
set lines=30 columns=100
call setline(1, ['x', '  foo', 'Foo'])
diffthis
vnew
call setline(1, ['foo  bar'])
diffthis
wincmd w
diffupdate
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=icase,iblank,context:2
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['x', 'qux', '  foo', 'a b c', 'hello', 'abd', 'qux', 'bar', 'bar baz qux', '	baz'])
diffthis
vnew
call setline(1, ['bar baz qux', 'qux', '  foo', 'a b c', 'abd', 'qux', 'bar', 'bar baz qux', '	baz'])
diffthis
2,2diffget
call setline(7, '	baz')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['hello', '  foo', '', 'foo', 'Foo', 'foo', 'a c b', 'zz', 'foo', 'abd', 'a c b', 'héllo'])
diffthis
new
call setline(1, ['hello', '  foo', '', 'foo', 'Foo', 'foo', 'a c b', 'zz', 'foo', 'abd', 'a c b', 'héllo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:patience,iwhiteall,inline:word
set lines=30 columns=100
call setline(1, ['zz', 'foo', 'abc', 'baz', 'hello', 'foo bar', 'bar baz qux', 'zz', 'bar'])
diffthis
vnew
call setline(1, ['foo', 'abc', 'baz', 'hello', 'foo bar', 'bar baz qux', 'zz', 'bar'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['x', 'bar baz qux', 'foo bar', 'baz', 'héllo', 'bar baz qux'])
diffthis
vnew
call setline(1, ['x', 'bar baz qux', 'foo bar', 'baz', 'héllo', 'bar baz qux'])
diffthis
3,4diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['', 'a c b', 'zz'])
diffthis
vnew
call setline(1, ['', 'a c b', 'zz'])
diffthis
normal! 11GJ
call setline(3, 'x')
normal! 5Gdp
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['x', 'foo  bar', 'héllo'])
diffthis
vnew
call setline(1, ['x', 'foo  bar'])
diffthis
undo
7,10diffput
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['bar', 'Foo', 'x', 'héllo', 'foo bar', 'x'])
diffthis
vnew
call setline(1, ['bar', 'Foo', 'x', 'x', 'héllo', 'foo bar', 'bar'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=context:2,icase,linematch:5
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['baz', 'baz', 'foo', 'foo', 'baz', 'baz', 'x', 'a c b', 'Foo', 'bar'])
diffthis
vnew
call setline(1, ['baz', 'baz', 'foo', 'foo', 'baz', 'baz', '	baz', 'a c b', 'Foo', 'bar'])
diffthis
vnew
call setline(1, ['bar', 'baz', 'foo', 'baz', 'x', 'a b c', 'qux', 'a c b', 'Foo', 'bar'])
diffthis
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:histogram
set lines=30 columns=100
call setline(1, ['', '', 'x', 'héllo', 'bar'])
diffthis
new
call setline(1, ['', '', 'x', 'héllo', 'bar'])
diffthis
normal! 5G2]c
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['x'])
diffthis
vnew
call setline(1, ['foo  bar'])
diffthis
3,5diffget
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo  bar', 'abc', '', 'a c b'])
diffthis
new
call setline(1, ['foo  bar', '', '', 'a c b'])
diffthis
undo
normal! 4Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:none,linematch:5
set lines=30 columns=100
call setline(1, ['qux', 'foo', 'abc', 'hello', 'foo', ''])
diffthis
new
call setline(1, ['qux', 'foo', 'abd', 'bar baz qux', 'foo', '', 'a c b'])
diffthis
new
call setline(1, ['qux', 'abd', 'baz', 'foo', ''])
diffthis
normal! 4G2dd
wincmd w
normal! 9Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abd', 'foo bar', '	baz', 'qux', 'foo', 'foo  bar', 'foo bar', 'abc', 'foo bar', '', '', 'bar baz qux'])
diffthis
vnew
call setline(1, ['abd', 'foo bar', '	baz', 'qux', 'foo', 'foo  bar', 'foo bar', 'abc', 'foo bar', '', 'foo  bar', 'bar baz qux'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:none,algorithm:histogram,inline:simple
set lines=30 columns=100
call setline(1, ['x', 'zz', 'abc', 'hello', 'héllo'])
diffthis
vnew
call setline(1, ['x', 'baz', 'abc'])
diffthis
call setline(6, 'foo')
call setline(2, 'abc')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar', 'a b c', 'hello', 'Foo'])
diffthis
vnew
call setline(1, ['bar', 'a b c', 'hello', 'Foo'])
diffthis
4,5diffget
normal! 4GOy
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['  foo', 'abd', 'abd', 'zz', 'Foo', 'x', 'baz', 'Foo', 'foo  bar'])
diffthis
new
call setline(1, ['  foo', 'abd', 'abd', 'zz', 'Foo', 'x', 'baz'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, [''])
diffthis
vnew
call setline(1, ['Foo'])
diffthis
vnew
call setline(1, ['	baz', 'x'])
diffthis
normal! 9G[c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar baz qux', 'x', 'héllo', 'abc', '	baz', ''])
diffthis
vnew
call setline(1, ['a b c', 'héllo', 'abc', '	baz'])
diffthis
normal! 3Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar', 'baz', 'bar baz qux', '', 'Foo', 'bar baz qux'])
diffthis
vnew
call setline(1, ['bar', 'baz', '	baz', 'bar baz qux', 'abc', 'Foo', 'bar baz qux'])
diffthis
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['Foo', 'abd', 'zz', 'hello', 'bar', '', 'a b c', 'hello', 'bar baz qux', 'hello'])
diffthis
new
call setline(1, ['Foo', 'abd', 'zz', 'hello', 'bar', '', 'a b c', 'hello', 'bar baz qux', 'hello', 'hello'])
diffthis
normal! 11Gzt
6,7diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['Foo', 'foo  bar', 'foo', 'hello'])
diffthis
vnew
call setline(1, ['Foo', 'foo  bar', 'hello', 'héllo'])
diffthis
vnew
call setline(1, ['Foo', 'foo  bar', 'foo', 'hello'])
diffthis
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:histogram
set lines=30 columns=100
call setline(1, ['qux'])
diffthis
new
call setline(1, [])
diffthis
new
call setline(1, ['abd', 'Foo'])
diffthis
normal! 7GOy
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhite,iwhiteall
set lines=30 columns=100
call setline(1, ['Foo', 'qux', 'bar baz qux', 'bar', ''])
diffthis
vnew
call setline(1, ['Foo', 'qux', 'bar baz qux', 'bar', 'qux'])
diffthis
vnew
call setline(1, ['Foo', 'qux'])
diffthis
call setline(8, 'foo  bar')
normal! 3Gdp
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['', 'bar baz qux'])
diffthis
vnew
call setline(1, ['', 'foo bar'])
diffthis
vnew
call setline(1, ['', 'bar baz qux', 'abd', 'héllo'])
diffthis
call setline(3, 'foo bar')
normal! 5G[c
call setline(8, '	baz')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:patience,algorithm:minimal,inline:simple
set lines=30 columns=100
call setline(1, ['baz', 'hello', 'Foo', 'a c b', 'qux', 'zz', 'x', 'abd'])
diffthis
vnew
call setline(1, ['baz', 'hello', 'Foo', 'a c b', 'qux', 'zz', 'x', 'abd'])
diffthis
vnew
call setline(1, ['qux', 'hello', 'qux', 'zz', 'abd'])
diffthis
call setline(8, '')
diffupdate
normal! 8Gccz
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['hello', 'abc', 'qux', '	baz', 'Foo', 'x', 'Foo'])
diffthis
new
call setline(1, ['abd', 'abc', 'bar', 'x', 'Foo'])
diffthis
normal! 3Gdp
call setline(8, 'abc')
call setline(3, '')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['zz', 'x', 'a c b', 'x', 'x', 'zz', 'foo  bar', 'foo bar', 'foo'])
diffthis
vnew
call setline(1, ['zz', 'x', 'a c b', 'x', 'x', 'zz', 'foo  bar', 'bar baz qux', 'foo bar', 'foo'])
diffthis
call setline(7, 'Foo')
1,5diffput
normal! 9Gdp
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['x', 'a b c', 'héllo', 'zz'])
diffthis
new
call setline(1, ['baz', 'x', 'a b c', 'a c b', 'héllo', 'zz', 'a b c'])
diffthis
new
call setline(1, ['x', 'a b c', 'héllo', 'zz'])
diffthis
normal! 6Gdo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['hello', 'qux', 'foo  bar', 'x', 'héllo', 'baz', '  foo', 'Foo', 'hello', 'bar baz qux', '  foo'])
diffthis
vnew
call setline(1, ['hello', 'qux', 'foo  bar', 'x', 'héllo', 'baz', '  foo', 'Foo', 'hello', 'bar baz qux'])
diffthis
normal! 1Gzt
normal! 3Gox
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['', 'baz'])
diffthis
vnew
call setline(1, ['', '  foo'])
diffthis
4,4diffget
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhite,inline:none,iblank
set lines=30 columns=100
call setline(1, ['abc', 'x', '	baz', '	baz'])
diffthis
vnew
call setline(1, ['foo bar', '	baz', '	baz'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['x', 'foo bar', '  foo', 'foo', 'abd', '  foo', '  foo', 'héllo', '	baz'])
diffthis
vnew
call setline(1, ['x', 'foo bar', '  foo', 'foo', 'abd', '  foo', '  foo', 'héllo', '	baz'])
diffthis
call setline(1, 'foo  bar')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['hello', 'foo  bar', 'a b c', '	baz', 'qux', '', 'x'])
diffthis
vnew
call setline(1, ['foo  bar', 'a b c', '	baz', 'qux', '', 'x'])
diffthis
normal! 1G]c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:histogram,linematch:5
set lines=30 columns=100
call setline(1, [])
diffthis
vnew
call setline(1, ['  foo', 'bar baz qux'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, [''])
diffthis
new
call setline(1, ['  foo', 'foo  bar', ''])
diffthis
normal! 7Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['x', 'zz', 'foo  bar', '', 'Foo', 'a b c'])
diffthis
vnew
call setline(1, ['x', 'zz', 'foo  bar', 'abc', '', 'foo bar', 'a b c'])
diffthis
normal! 2G2dd
normal! 6G[c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:word
set lines=30 columns=100
call setline(1, ['bar', 'bar', 'héllo', 'x', 'héllo', 'hello', 'a b c', 'foo bar', 'Foo'])
diffthis
vnew
call setline(1, ['bar', 'bar', 'héllo', '	baz', 'qux', 'hello', 'a b c', 'foo bar', 'Foo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, [])
diffthis
vnew
call setline(1, ['baz', 'a b c'])
diffthis
vnew
call setline(1, [])
diffthis
1,5diffput
normal! 7G2]c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:word,algorithm:histogram
set lines=30 columns=100
call setline(1, ['  foo', 'Foo'])
diffthis
new
call setline(1, ['  foo', 'Foo'])
diffthis
new
call setline(1, ['hello'])
diffthis
normal! 12Gzt
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abd', 'x', 'foo  bar'])
diffthis
vnew
call setline(1, ['qux', 'abd'])
diffthis
call setline(6, 'abc')
normal! 8Gdp
normal! 6Gdd
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['abd', 'abc', 'Foo', 'baz', 'héllo', 'héllo', 'x', 'Foo'])
diffthis
vnew
call setline(1, ['x', 'a b c', 'abc', 'qux', 'bar baz qux', 'baz', 'héllo', 'héllo', 'x', 'Foo'])
diffthis
vnew
call setline(1, ['abd', 'abc', 'Foo', 'héllo', 'héllo', 'x', 'Foo'])
diffthis
normal! 1Gzt
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a c b', 'bar baz qux', 'bar baz qux', 'a c b', 'zz', 'abd'])
diffthis
vnew
call setline(1, ['a c b', 'bar baz qux', 'bar baz qux', 'baz', 'zz', 'abd'])
diffthis
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:simple
set lines=30 columns=100
call setline(1, ['abc', 'a b c', '', '', 'hello', 'baz'])
diffthis
vnew
call setline(1, ['abc', '', '', 'hello', 'a c b', 'baz'])
diffthis
call setline(8, 'x')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['hello', 'baz', 'bar', 'x', 'hello', 'x', 'hello', 'abd', 'hello', ''])
diffthis
vnew
call setline(1, ['hello', 'baz', 'bar', 'x', 'hello', 'x', 'hello', 'abd', 'hello', ''])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, [])
diffthis
new
call setline(1, [])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abc', 'a c b', 'baz', 'héllo', ''])
diffthis
vnew
call setline(1, ['abc', 'a c b', 'baz', ''])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['foo  bar', 'zz', 'zz', 'abc'])
diffthis
vnew
call setline(1, ['foo  bar', 'zz', 'zz', 'abc'])
diffthis
normal! 9G[c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar', 'x', 'hello', 'hello', 'bar baz qux', 'x', 'a c b', 'qux'])
diffthis
vnew
call setline(1, ['x', 'hello', 'hello', 'bar baz qux', 'x', 'a c b', 'qux'])
diffthis
normal! 8GOy
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhite
set lines=30 columns=100
call setline(1, ['bar baz qux', 'abc', 'zz', 'baz', 'foo', 'foo bar', 'a c b', 'foo  bar', 'foo  bar'])
diffthis
vnew
call setline(1, ['bar baz qux', 'baz', 'zz', 'foo', 'foo bar', 'foo  bar', 'foo  bar', 'foo  bar'])
diffthis
vnew
call setline(1, ['bar baz qux', 'abc', 'zz', 'baz', 'foo', 'abd', 'foo  bar', '  foo'])
diffthis
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo', 'Foo'])
diffthis
vnew
call setline(1, ['abd', 'Foo'])
diffthis
normal! 10Gdo
normal! 4Gzt
normal! 5Gdp
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar baz qux', '  foo', 'zz', '  foo', '  foo', 'a b c', 'x', 'hello', 'baz'])
diffthis
vnew
call setline(1, ['  foo', 'zz', '  foo', 'a b c', 'x', 'hello'])
diffthis
vnew
call setline(1, ['bar baz qux', '  foo', 'zz', 'Foo', 'foo  bar', 'a b c', 'hello', 'a b c', 'baz'])
diffthis
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a c b'])
diffthis
new
call setline(1, ['a c b'])
diffthis
new
call setline(1, ['a c b'])
diffthis
normal! 11Gzt
call setline(7, '')
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['  foo', 'abd', 'a c b', 'foo  bar', 'foo bar'])
diffthis
vnew
call setline(1, ['  foo', 'abd', 'a c b', 'foo  bar', 'foo bar'])
diffthis
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:minimal,linematch:5
set lines=30 columns=100
call setline(1, [])
diffthis
vnew
call setline(1, [])
diffthis
8,11diffput
normal! 6GOy
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abc', '	baz', 'bar', 'zz', 'foo bar', 'qux', 'x'])
diffthis
vnew
call setline(1, ['abc', '	baz', 'a b c', 'bar', 'zz', 'foo bar', 'qux', 'x'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['x', '	baz', 'baz', 'foo bar', 'abc'])
diffthis
vnew
call setline(1, ['x', '	baz', 'baz', 'foo bar', 'a c b', 'abc'])
diffthis
vnew
call setline(1, ['x', '	baz', 'baz', 'foo bar', 'abc'])
diffthis
normal! 7Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:simple
set lines=30 columns=100
call setline(1, ['a b c', 'zz', 'foo  bar', 'héllo', 'hello', 'a c b'])
diffthis
new
call setline(1, ['a b c', 'zz', 'foo  bar', 'héllo', 'hello', 'a c b'])
diffthis
normal! 8G[c
wincmd w
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['foo bar', 'hello', 'Foo', '  foo', 'a c b'])
diffthis
vnew
call setline(1, ['foo bar', 'foo bar', '  foo', 'abd', 'a c b'])
diffthis
wincmd w
call setline(5, 'x')
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:none,inline:simple
set lines=30 columns=100
call setline(1, ['foo  bar', '', 'héllo', 'foo bar', 'a b c', 'foo bar', 'bar', 'foo bar'])
diffthis
new
call setline(1, ['foo  bar', '', 'foo bar', 'a b c', '  foo', 'abc', 'baz', 'bar', 'foo bar'])
diffthis
normal! 3Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhiteeol,iblank
set lines=30 columns=100
call setline(1, ['baz', 'foo  bar', 'Foo', '', 'a c b', 'héllo'])
diffthis
vnew
call setline(1, ['baz', 'foo  bar', 'Foo', 'x', 'foo', 'a c b', 'héllo'])
diffthis
normal! 12Gzt
normal! 11G[c
call setline(6, 'héllo')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar'])
diffthis
vnew
call setline(1, [])
diffthis
normal! 2Gox
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:histogram,algorithm:patience
set lines=30 columns=100
call setline(1, ['foo  bar', 'foo', 'qux', 'foo bar'])
diffthis
vnew
call setline(1, ['foo  bar', 'Foo', 'qux', 'foo bar'])
diffthis
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['foo', '	baz', 'héllo', 'qux', 'baz', 'abd', 'bar baz qux', 'Foo', 'bar', 'x', 'a b c', ''])
diffthis
vnew
call setline(1, ['héllo', '	baz', 'héllo', 'qux', 'baz', 'abd', '  foo', 'Foo', 'bar', 'x', 'a b c', ''])
diffthis
wincmd w
normal! 7Gdd
normal! 2GJ
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['zz', 'abd'])
diffthis
vnew
call setline(1, ['foo  bar', 'zz'])
diffthis
vnew
call setline(1, ['zz', 'abd'])
diffthis
wincmd w
normal! 6GJ
normal! 1Gox
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['hello', 'bar baz qux', 'Foo'])
diffthis
vnew
call setline(1, ['hello', 'bar', 'hello'])
diffthis
vnew
call setline(1, ['hello'])
diffthis
8,9diffget
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:word,icase
set lines=30 columns=100
call setline(1, [])
diffthis
vnew
call setline(1, [])
diffthis
normal! 1G[c
normal! 6G2]c
normal! 10Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a b c', 'qux', '	baz', 'hello', 'foo', 'héllo'])
diffthis
vnew
call setline(1, ['a b c', 'qux', '	baz', 'hello', 'baz', 'héllo'])
diffthis
undo
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['bar baz qux', 'bar', 'bar', 'abd', 'abd', 'zz'])
diffthis
vnew
call setline(1, ['bar baz qux', 'bar', 'foo bar', 'abd', 'abd', 'zz'])
diffthis
vnew
call setline(1, ['bar baz qux', 'bar', 'bar', '	baz', 'abd', 'abd', 'zz'])
diffthis
diffupdate
normal! 7Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhiteeol,inline:none,iwhite
set lines=30 columns=100
call setline(1, ['bar', 'x', 'bar', '', 'Foo', '	baz', 'bar', 'baz', 'x', 'x', 'foo  bar'])
diffthis
vnew
call setline(1, ['bar', 'x', 'bar', '  foo', 'Foo', '	baz', 'bar baz qux', 'bar', 'baz', 'x', 'x', 'foo  bar'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:minimal
set lines=30 columns=100
call setline(1, ['x', 'abd', '', 'a b c', 'foo bar', 'bar', 'baz', 'a b c', 'a b c', 'a c b', 'abd'])
diffthis
vnew
call setline(1, ['x', 'zz', '', 'qux', 'foo  bar', 'foo bar', 'bar', 'baz', 'zz', 'a b c', 'a c b', 'abd'])
diffthis
4,8diffget
undo
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['qux', 'abc', 'héllo', 'bar baz qux', 'foo', 'hello', 'hello', 'bar', 'foo  bar', ''])
diffthis
new
call setline(1, ['qux', 'abc', 'héllo', 'bar baz qux', 'foo', 'hello', 'hello', 'baz', 'bar', 'foo  bar', ''])
diffthis
diffupdate
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['x', 'a c b', 'bar', '	baz', 'baz', 'x', 'a b c', 'x', '  foo', 'foo'])
diffthis
new
call setline(1, ['baz', 'x', 'a c b', 'bar', '	baz', 'hello', 'x', 'a b c', 'baz', 'foo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:minimal,icase,iwhiteeol
set lines=30 columns=100
call setline(1, ['héllo', 'baz', 'bar baz qux', 'baz', '  foo'])
diffthis
vnew
call setline(1, ['zz', 'baz', 'bar baz qux', 'baz', '  foo'])
diffthis
3,7diffput
normal! 5Gdo
call setline(2, 'zz')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['héllo', 'zz', 'zz', '', 'héllo', '', 'a b c', 'héllo'])
diffthis
vnew
call setline(1, ['héllo', '', 'zz', '', 'zz', '', '', 'zz', 'héllo'])
diffthis
diffupdate
call setline(5, 'abd')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['abc', 'a c b', 'zz'])
diffthis
vnew
call setline(1, ['abc', 'a c b', 'zz'])
diffthis
normal! 6Gzt
normal! 5G[c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:histogram,algorithm:minimal,iblank
set lines=30 columns=100
call setline(1, ['foo  bar', 'hello'])
diffthis
vnew
call setline(1, ['abd', 'a b c', 'foo  bar', 'hello'])
diffthis
call setline(7, 'bar')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:none,algorithm:histogram,context:2
set lines=30 columns=100
call setline(1, ['bar', 'héllo', 'foo', 'bar baz qux', 'a b c', 'héllo', '	baz', '  foo', 'foo bar', 'héllo'])
diffthis
vnew
call setline(1, ['bar', 'a c b', 'héllo', 'bar baz qux', 'a b c', 'héllo', '	baz', '  foo', 'foo bar', 'foo bar'])
diffthis
normal! 9G2]c
wincmd w
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abc', 'zz', 'foo  bar', 'a b c', 'qux', 'héllo', 'foo  bar', 'qux'])
diffthis
vnew
call setline(1, ['abc', 'zz', 'foo  bar', 'a b c', 'qux', 'héllo', 'foo  bar', 'qux'])
diffthis
normal! 6Gzt
7,8diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['zz', 'héllo', 'baz', 'hello', 'Foo', 'abd', 'a c b', 'zz'])
diffthis
vnew
call setline(1, ['baz', 'abc', 'zz', 'Foo', 'hello', 'Foo', 'abd', 'a c b', 'zz'])
diffthis
normal! 5Gccz
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['héllo', 'foo', 'foo  bar', 'a c b', 'x', 'baz'])
diffthis
vnew
call setline(1, ['héllo', 'héllo', 'foo', 'foo  bar', 'a c b', 'x', 'Foo'])
diffthis
vnew
call setline(1, ['héllo', 'foo', 'foo  bar', 'a c b', 'x', 'baz'])
diffthis
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhite
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['baz', 'a c b', 'bar', 'abd'])
diffthis
vnew
call setline(1, ['hello', 'baz', 'bar'])
diffthis
vnew
call setline(1, ['a c b', 'bar', '  foo', 'Foo'])
diffthis
undo
8,8diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a b c', 'x', 'a c b'])
diffthis
new
call setline(1, ['a b c', 'x', 'a c b'])
diffthis
new
call setline(1, ['a b c', 'a c b', 'abd'])
diffthis
normal! 3Gdo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['', '  foo', 'bar baz qux', 'hello', 'hello', 'a b c', '  foo', 'zz', 'Foo', 'foo  bar', 'Foo'])
diffthis
vnew
call setline(1, ['', '  foo', 'bar baz qux', 'hello', 'hello', 'a b c', '  foo', 'zz', 'Foo', 'foo  bar', 'Foo'])
diffthis
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:minimal,algorithm:patience
set lines=30 columns=100
call setline(1, ['x', 'bar', 'héllo', 'bar baz qux', 'x', 'foo  bar', '', 'bar', 'abd', 'héllo'])
diffthis
vnew
call setline(1, ['  foo', 'bar', 'héllo', 'bar baz qux', 'x', '', 'hello', 'bar', 'abd', 'héllo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:patience
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['bar baz qux', 'qux', 'bar baz qux'])
diffthis
vnew
call setline(1, ['bar baz qux', 'qux', 'a c b'])
diffthis
vnew
call setline(1, ['a b c'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['hello', '  foo', 'bar baz qux', 'x', 'qux', 'x', 'baz', 'abc', '  foo', '  foo', 'foo  bar'])
diffthis
new
call setline(1, ['hello', 'bar', 'bar baz qux', 'foo', 'qux', 'x', 'baz', 'abc', '  foo', '  foo', 'foo  bar'])
diffthis
diffupdate
5,6diffput
normal! 7Gdd
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo', 'abd', 'héllo', 'foo bar', '  foo'])
diffthis
new
call setline(1, ['foo', 'abd', 'héllo', 'foo bar', '  foo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['x', 'foo  bar', 'foo  bar'])
diffthis
vnew
call setline(1, ['héllo', 'a b c'])
diffthis
normal! 9Gox
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a c b', 'foo bar', '', 'zz', 'foo  bar'])
diffthis
vnew
call setline(1, ['a c b', 'foo bar', '', 'zz', 'foo  bar'])
diffthis
normal! 9GOy
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a c b', 'foo  bar', 'foo', '	baz', 'hello', 'bar', 'foo bar', 'abc', 'qux', 'héllo', 'abc', 'hello'])
diffthis
vnew
call setline(1, ['a c b', 'foo  bar', 'Foo', '	baz', 'hello', 'bar', 'foo bar', 'abc', 'qux', 'héllo', 'hello'])
diffthis
normal! 4G2]c
normal! 11GJ
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['x', 'héllo', 'bar', 'abc', 'a b c', 'abc', 'abc', 'bar'])
diffthis
new
call setline(1, ['x', 'héllo', 'bar', 'a b c', 'abc'])
diffthis
new
call setline(1, ['x', 'héllo', 'bar', '  foo', 'zz', 'bar baz qux'])
diffthis
normal! 9G2]c
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=linematch:5
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['héllo', 'bar', 'qux', 'baz', 'abc', 'abc', 'Foo', 'foo bar', 'hello'])
diffthis
new
call setline(1, ['héllo', 'zz', 'bar', 'qux', 'baz', 'abc', 'abc', 'foo bar', 'hello', 'Foo'])
diffthis
new
call setline(1, ['héllo', 'bar', 'qux', 'baz', 'abc', 'abc', 'Foo', 'foo bar', 'hello'])
diffthis
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:patience,icase,context:2
set lines=30 columns=100
call setline(1, ['qux', 'foo  bar', 'foo', 'abd', '', '  foo', 'x', 'zz', 'x'])
diffthis
new
call setline(1, ['qux', 'foo  bar', 'foo', 'qux', 'abd', '', '  foo', 'foo bar', 'x', 'foo bar', 'x', 'bar'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhiteall,inline:none
set lines=30 columns=100
call setline(1, ['zz', 'Foo', '  foo', 'foo', 'a b c', '', 'abc', 'a c b', 'abc'])
diffthis
vnew
call setline(1, ['zz', 'Foo', 'héllo', 'foo', 'abc', 'a c b', 'abc'])
diffthis
call setline(7, '')
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar baz qux', 'x', 'foo bar'])
diffthis
vnew
call setline(1, ['bar'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo  bar', 'bar', 'bar baz qux', 'baz', '  foo', '  foo', 'foo bar', 'foo bar', 'bar'])
diffthis
vnew
call setline(1, ['a c b', 'bar', 'bar baz qux', 'baz', '  foo', '  foo', 'hello', 'foo bar', 'foo  bar'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:histogram
set lines=30 columns=100
call setline(1, ['bar baz qux', 'foo', 'héllo', '	baz'])
diffthis
vnew
call setline(1, ['bar baz qux', 'abd', 'héllo', 'bar baz qux'])
diffthis
vnew
call setline(1, ['bar baz qux', 'héllo', '	baz', '  foo', 'bar'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:word,inline:simple,iwhite
set lines=30 columns=100
call setline(1, [])
diffthis
vnew
call setline(1, ['	baz'])
diffthis
diffupdate
5,8diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:patience
set lines=30 columns=100
call setline(1, ['  foo', 'a b c', 'zz', 'x', 'foo', 'zz', 'foo', 'abd', 'foo bar', 'foo  bar', 'héllo'])
diffthis
vnew
call setline(1, ['  foo', 'a b c', 'zz', 'x', 'foo', 'zz', 'foo', 'abd', 'foo bar', 'foo  bar', 'héllo'])
diffthis
normal! 10Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhiteall,algorithm:histogram,linematch:5
set lines=30 columns=100
call setline(1, ['', '	baz', 'qux'])
diffthis
vnew
call setline(1, ['qux', '	baz', 'bar', 'qux', 'abc', 'héllo'])
diffthis
vnew
call setline(1, ['', '	baz', 'bar'])
diffthis
normal! 2Gccz
normal! 10Gox
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:patience
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['a b c', 'abd', '', 'héllo', 'héllo', 'foo  bar', 'foo bar'])
diffthis
vnew
call setline(1, ['a b c', 'abd', '', 'x', 'foo  bar', '  foo'])
diffthis
vnew
call setline(1, ['a b c', 'abd', '', 'héllo', 'foo  bar', 'foo bar'])
diffthis
wincmd w
wincmd w
normal! 5GOy
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhite,inline:word,algorithm:histogram
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['foo  bar', 'abd', '	baz', 'foo', 'foo  bar', '  foo', '', 'bar'])
diffthis
vnew
call setline(1, ['foo  bar', 'abd', '	baz', 'foo', 'foo  bar', '  foo', '', 'bar'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abd', 'x', 'bar baz qux', 'abc', 'foo  bar', 'zz', 'hello', 'a c b', 'Foo', 'qux', 'a b c'])
diffthis
new
call setline(1, ['x', 'bar baz qux', 'abc', 'zz', 'a c b', 'Foo', 'qux', 'héllo', 'a b c'])
diffthis
new
call setline(1, ['abd', 'x', 'bar baz qux', 'abc', 'foo  bar', 'zz', 'hello', 'a c b', 'Foo', 'qux', 'a b c'])
diffthis
normal! 8Gzt
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:simple
set lines=30 columns=100
call setline(1, ['baz', 'foo  bar', 'abd', 'abc', 'hello', '  foo', 'abd', 'héllo', 'abd', 'foo  bar', 'héllo', 'a b c'])
diffthis
vnew
call setline(1, ['baz', 'foo  bar', 'bar', 'foo bar', 'abc', 'hello', '  foo', 'bar baz qux', 'héllo', 'foo  bar', 'héllo', 'a b c', 'qux'])
diffthis
normal! 5G2dd
normal! 12G2dd
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=icase,iwhite,inline:word
set lines=30 columns=100
call setline(1, ['foo', 'Foo', 'abd', 'x', 'foo  bar', 'bar baz qux', 'abc', 'foo', 'foo  bar', 'a c b', '  foo'])
diffthis
vnew
call setline(1, ['foo', 'Foo', 'abd', 'qux', 'foo  bar', 'bar baz qux', 'abc', 'foo', 'foo  bar', 'a c b', '  foo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:simple,algorithm:histogram
set lines=30 columns=100
call setline(1, ['foo bar', 'bar', 'bar', 'qux', 'bar', 'foo bar', 'bar baz qux', 'baz', 'abc', 'zz'])
diffthis
vnew
call setline(1, ['foo bar', 'bar', 'bar', 'qux', 'Foo', 'foo  bar', '  foo', 'bar baz qux', 'baz', 'abc', 'zz'])
diffthis
vnew
call setline(1, ['foo bar', 'bar', 'bar', 'qux', 'bar', 'foo bar', 'baz', 'abc', 'zz'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abd'])
diffthis
vnew
call setline(1, [])
diffthis
wincmd w
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo  bar', '', 'abd', 'abd', 'Foo', 'a b c', 'bar baz qux', '', 'héllo', 'héllo'])
diffthis
vnew
call setline(1, ['foo  bar', '', 'abd', 'abd', 'Foo', 'a b c', 'bar baz qux', '', 'héllo', 'héllo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a b c', '  foo', 'baz', 'qux', 'foo  bar', 'bar baz qux', 'héllo', 'bar baz qux', ''])
diffthis
vnew
call setline(1, ['a b c', 'baz', 'qux', 'foo  bar', 'bar baz qux', 'héllo', 'bar baz qux', ''])
diffthis
undo
normal! 1Gdd
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:histogram,inline:none,icase
set lines=30 columns=100
call setline(1, ['héllo', 'a b c', 'baz', 'abc', 'bar', 'zz', 'x'])
diffthis
new
call setline(1, ['héllo', 'a b c', 'baz', 'abc', 'bar', 'zz', 'x'])
diffthis
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['zz', 'abc', 'x', 'zz', 'x', '  foo', 'bar baz qux', 'bar'])
diffthis
vnew
call setline(1, ['héllo', 'zz', 'abc', 'x', 'zz', 'x', '  foo', 'bar baz qux'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['bar', '  foo', 'foo  bar', '', 'a b c', 'qux', 'zz', ''])
diffthis
vnew
call setline(1, ['bar', 'foo  bar', '', 'a b c', 'qux', 'zz', ''])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['	baz', 'x', 'foo  bar', 'foo  bar', '	baz', 'zz', 'héllo', 'bar baz qux', 'zz', 'foo'])
diffthis
new
call setline(1, ['	baz', 'x', 'foo', 'foo  bar', 'a c b', 'zz', 'zz', 'héllo', 'bar baz qux', 'zz', 'bar baz qux'])
diffthis
call setline(6, 'a c b')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:simple
set lines=30 columns=100
call setline(1, ['hello', 'bar baz qux', 'abd', 'qux', 'baz', 'qux', 'foo  bar'])
diffthis
vnew
call setline(1, ['bar baz qux', 'abd', 'foo  bar', 'qux', 'baz', 'qux', 'foo  bar'])
diffthis
vnew
call setline(1, ['hello', 'qux', 'bar baz qux', 'abd', 'qux', 'zz', 'qux', 'zz'])
diffthis
normal! 12Gccz
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iblank,inline:word
set lines=30 columns=100
call setline(1, [])
diffthis
vnew
call setline(1, ['Foo'])
diffthis
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=icase,inline:word,iwhiteall
set lines=30 columns=100
call setline(1, ['foo bar', 'foo bar', 'foo'])
diffthis
vnew
call setline(1, ['foo bar', 'foo bar', 'foo', 'héllo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a c b', 'foo', 'foo bar', 'Foo', 'bar baz qux', 'bar baz qux', 'foo', 'foo bar'])
diffthis
vnew
call setline(1, ['a c b', 'foo', 'foo bar', 'Foo', 'bar baz qux', 'héllo', 'bar baz qux', 'foo', 'foo bar'])
diffthis
vnew
call setline(1, ['a c b', 'a c b', 'foo bar', '	baz', 'bar baz qux', 'foo', 'foo bar'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['x', 'abd', 'bar baz qux', 'a b c', 'baz', '', 'baz', 'héllo', 'hello'])
diffthis
new
call setline(1, ['abd', 'bar baz qux', 'a b c', 'baz', '', 'baz', 'héllo', 'hello'])
diffthis
call setline(2, 'zz')
normal! 9Gyyp
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['zz', '	baz', 'abc', 'héllo', '', 'a b c', 'bar baz qux', 'foo bar', 'x', 'a c b'])
diffthis
vnew
call setline(1, ['abc', 'bar', '  foo', '', 'a b c', 'abc', 'foo bar', 'x', 'a c b'])
diffthis
vnew
call setline(1, ['zz', '	baz', 'abc', 'héllo', '', 'a b c', 'x', 'abc', 'abd'])
diffthis
call setline(1, '')
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo bar', 'héllo'])
diffthis
vnew
call setline(1, ['foo bar', 'héllo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['baz', 'hello', 'x', 'hello', 'héllo', 'abc', 'foo  bar', 'bar', 'abd', '  foo'])
diffthis
vnew
call setline(1, ['baz', 'hello', 'x', 'hello', 'héllo', 'abc', 'foo  bar', 'bar', 'abd', '  foo'])
diffthis
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=linematch:5
set lines=30 columns=100
call setline(1, ['  foo', 'foo bar', 'x'])
diffthis
vnew
call setline(1, ['  foo', 'foo bar', 'x'])
diffthis
call setline(6, '	baz')
undo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhite,context:2,iblank
set lines=30 columns=100
call setline(1, ['bar', '	baz', 'héllo', '  foo', 'baz', 'foo', 'foo', 'hello', 'qux', 'foo bar'])
diffthis
vnew
call setline(1, ['bar', '	baz', 'héllo', '  foo', 'baz', 'foo', 'hello', 'foo bar'])
diffthis
normal! 10G]c
normal! 4Gdo
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['zz', 'abd', 'qux', 'a c b', 'bar', 'a b c', '  foo', 'héllo', 'baz'])
diffthis
vnew
call setline(1, ['zz', 'abd', 'qux', 'a c b', 'bar', 'a b c', '  foo', 'héllo', 'baz'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:histogram
set lines=30 columns=100
call setline(1, ['zz', 'foo  bar', 'abd', 'qux', 'hello', 'bar baz qux', '	baz', '  foo'])
diffthis
vnew
call setline(1, ['zz', 'baz', 'baz', '  foo', 'bar baz qux', 'hello', 'bar baz qux', '	baz', '  foo'])
diffthis
undo
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=algorithm:histogram,inline:word,iwhiteall
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['a c b', 'bar', 'Foo', 'foo', 'a c b', 'zz', 'hello', 'abd', 'foo bar', 'zz', 'qux', 'bar baz qux'])
diffthis
new
call setline(1, ['a c b', 'bar', 'Foo', 'foo', 'a c b', 'zz', 'hello', 'a b c', 'a b c', 'foo bar', 'zz', 'qux'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['abd', 'abc', 'bar baz qux', '	baz', 'zz', 'baz', 'x', 'a c b', 'zz'])
diffthis
new
call setline(1, ['abd', 'bar baz qux', '	baz', '  foo', 'abd', 'zz', 'baz', 'foo  bar', 'x', 'a c b'])
diffthis
wincmd w
call setline(7, 'qux')
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['a c b', 'héllo', 'a b c', 'baz', 'hello', '	baz', 'zz', 'qux'])
diffthis
vnew
call setline(1, ['a c b', 'a c b', 'a b c', 'hello', '	baz', 'zz', 'qux'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=linematch:5,algorithm:patience
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['	baz', '', 'a c b', 'foo  bar', 'bar baz qux', 'x'])
diffthis
vnew
call setline(1, ['	baz', 'bar', 'foo bar', 'foo  bar', 'bar baz qux'])
diffthis
normal! 10G2]c
normal! 10Gzt
normal! 11GOy
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:word
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['foo bar', '  foo', ''])
diffthis
new
call setline(1, ['foo bar', '  foo', ''])
diffthis
call setline(7, 'foo bar')
call setline(6, '  foo')
diffupdate
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhite,context:2
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['	baz', 'bar', 'a b c', '', 'x'])
diffthis
new
call setline(1, ['bar', 'abd', 'bar'])
diffthis
3,4diffget
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['foo bar', 'x', 'zz', 'qux', '	baz', '  foo', 'a c b', 'héllo'])
diffthis
new
call setline(1, ['foo bar', 'x', 'qux', 'zz', 'qux', '	baz', 'bar baz qux', '  foo', 'a c b'])
diffthis
7,7diffput
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set lines=30 columns=100
call setline(1, ['x', '', 'Foo', '', 'bar', 'hello', 'hello', 'bar', 'zz', 'x'])
diffthis
vnew
call setline(1, ['x', '', 'Foo', '', 'bar', 'hello', 'hello', 'bar', 'zz', 'x'])
diffthis
diffupdate
undo
normal! 5Gdo
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=inline:none
set lines=30 columns=100
call setline(1, ['a b c', 'abc', 'Foo'])
diffthis
vnew
call setline(1, ['abc', 'a b c', 'abc', 'Foo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=linematch:5,context:2
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['  foo', 'bar', 'qux', 'a c b'])
diffthis
new
call setline(1, ['  foo', 'hello', ''])
diffthis
new
call setline(1, ['  foo', 'foo  bar', 'bar'])
diffthis
wincmd w
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip+=iwhiteall,inline:none,algorithm:histogram
set lines=30 columns=100
call setline(1, ['héllo'])
diffthis
vnew
call setline(1, ['héllo'])
diffthis
call DiffState()
"---
function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction
set dip-=linematch:40
set lines=30 columns=100
call setline(1, ['hello', 'Foo', 'abc', 'héllo', 'hello', 'abc', 'abc', 'qux', 'abc'])
diffthis
vnew
call setline(1, ['baz', 'Foo', 'abc', 'héllo', 'hello', 'abc', 'abc', 'abc'])
diffthis
vnew
call setline(1, ['abc', 'abc', 'héllo', 'hello', 'abc', 'abc', 'qux', '	baz'])
diffthis
undo
call DiffState()
