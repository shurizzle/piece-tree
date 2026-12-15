set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'alto'}, {'word': 'alpine', 'info': "\tTab\nend"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=2
let g:items = [{'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto'}, {'word': 'alpine', 'info': ''}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': "x\n"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=1
let g:items = [{'word': 'also', 'info': 'one line'}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'alps'}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=20
let g:items = [{'word': 'alps', 'info': ''}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=2
let g:items = [{'word': 'alpha', 'info': ''}, {'word': 'alpine'}, {'word': 'altar', 'info': "x\n"}, {'word': 'alps', 'info': "\tTab\nend"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=0
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}, {'word': 'altar'}, {'word': 'also', 'info': ''}, {'word': 'alpha', 'info': "x\n"}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}, {'word': 'also', 'info': 'one line'}, {'word': 'alpine'}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=20
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
let g:items = [{'word': 'alto', 'info': ''}, {'word': 'alpine', 'info': ''}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=0
let g:items = [{'word': 'also', 'info': 'one line'}, {'word': 'altar', 'info': ''}, {'word': 'alto', 'info': "\tTab\nend"}, {'word': 'alps', 'info': "two\nlines"}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=20
let g:items = [{'word': 'altar', 'info': "\tTab\nend"}, {'word': 'also', 'info': ''}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=1
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}, {'word': 'alpine'}, {'word': 'altar', 'info': ''}, {'word': 'alto', 'info': 'one line'}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=0
let g:items = [{'word': 'also', 'info': "\tTab\nend"}, {'word': 'alps'}, {'word': 'altar', 'info': ''}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
let g:items = [{'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': "a\nb\nc\nd\ne"}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=2
let g:items = [{'word': 'also', 'info': "x\n"}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alps', 'info': "x\n"}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'altar', 'info': "two\nlines"}, {'word': 'alpine', 'info': ''}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=20
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=0
let g:items = [{'word': 'altar'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
let g:items = [{'word': 'also', 'info': 'one line'}, {'word': 'alpine', 'info': "two\nlines"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=20
let g:items = [{'word': 'alto', 'info': ''}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=1
let g:items = [{'word': 'alps', 'info': 'one line'}, {'word': 'alpine', 'info': 'one line'}, {'word': 'altar', 'info': "\tTab\nend"}, {'word': 'alto'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
let g:items = [{'word': 'alpha', 'info': 'one line'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=2
let g:items = [{'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': ''}, {'word': 'alpine'}, {'word': 'alto', 'info': "x\n"}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=20
let g:items = [{'word': 'alpha'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alto', 'info': "two\nlines"}, {'word': 'alpine', 'info': 'one line'}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=1
let g:items = [{'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps'}, {'word': 'alto', 'info': "\tTab\nend"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=1
let g:items = [{'word': 'alpha', 'info': 'one line'}, {'word': 'alps', 'info': "x\n"}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
let g:items = [{'word': 'alto', 'info': "a\nb\nc\nd\ne"}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=5
let g:items = [{'word': 'alpha'}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
let g:items = [{'word': 'alto'}, {'word': 'also', 'info': 'one line'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=5
let g:items = [{'word': 'alto', 'info': "x\n"}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'also', 'info': "\tTab\nend"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=2
let g:items = [{'word': 'altar', 'info': 'one line'}, {'word': 'also'}, {'word': 'alpine', 'info': 'one line'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alto', 'info': "a\nb\nc\nd\ne"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
let g:items = [{'word': 'alps'}, {'word': 'altar'}, {'word': 'alpha', 'info': "x\n"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alps', 'info': ''}, {'word': 'alpine', 'info': "two\nlines"}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=0
let g:items = [{'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpha', 'info': "x\n"}, {'word': 'altar'}, {'word': 'also', 'info': 'one line'}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=0
let g:items = [{'word': 'alpha'}, {'word': 'altar', 'info': "\tTab\nend"}, {'word': 'alps', 'info': ''}, {'word': 'alto', 'info': "x\n"}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
let g:items = [{'word': 'altar', 'info': ''}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': "a\nb\nc\nd\ne"}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
let g:items = [{'word': 'alpine', 'info': ''}, {'word': 'alpha'}, {'word': 'altar', 'info': ''}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': ''}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=20
let g:items = [{'word': 'alpha', 'info': 'one line'}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps'}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': "x\n"}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
let g:items = [{'word': 'altar', 'info': "x\n"}, {'word': 'alps'}, {'word': 'alto', 'info': "x\n"}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'also', 'info': "x\n"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=2
let g:items = [{'word': 'altar', 'info': ''}, {'word': 'also', 'info': "x\n"}, {'word': 'alpine', 'info': ''}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=20
let g:items = [{'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar', 'info': ''}, {'word': 'alpine', 'info': "two\nlines"}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=5
let g:items = [{'word': 'alps', 'info': "two\nlines"}, {'word': 'also', 'info': 'one line'}, {'word': 'altar', 'info': 'one line'}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=20
let g:items = [{'word': 'alpha'}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine'}, {'word': 'altar', 'info': 'one line'}, {'word': 'alto', 'info': "x\n"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alpine', 'info': "x\n"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
let g:items = [{'word': 'alpha', 'info': 'one line'}, {'word': 'alps', 'info': 'one line'}, {'word': 'alpine'}, {'word': 'altar', 'info': "two\nlines"}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
let g:items = [{'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps', 'info': "x\n"}, {'word': 'altar'}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=0
let g:items = [{'word': 'alpine', 'info': "two\nlines"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=0
let g:items = [{'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'also'}, {'word': 'alpine'}, {'word': 'alps', 'info': ''}, {'word': 'alto'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=20
let g:items = [{'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps', 'info': "x\n"}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=5
let g:items = [{'word': 'alto', 'info': "\tTab\nend"}, {'word': 'alps'}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alto', 'info': "x\n"}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=5
let g:items = [{'word': 'alps'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=2
let g:items = [{'word': 'alpine'}, {'word': 'alps', 'info': 'one line'}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=5
let g:items = [{'word': 'alto'}, {'word': 'alpha', 'info': ''}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alpine', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': ''}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=20
let g:items = [{'word': 'also', 'info': "two\nlines"}, {'word': 'alpha', 'info': 'one line'}, {'word': 'alpine', 'info': ''}, {'word': 'altar', 'info': ''}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=0
let g:items = [{'word': 'alto'}, {'word': 'altar', 'info': "\tTab\nend"}, {'word': 'also'}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=5
let g:items = [{'word': 'also', 'info': "two\nlines"}, {'word': 'alpine', 'info': "\tTab\nend"}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=1
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}, {'word': 'altar'}, {'word': 'also', 'info': "two\nlines"}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine', 'info': 'one line'}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
let g:items = [{'word': 'alps', 'info': 'one line'}, {'word': 'alpine'}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=20
let g:items = [{'word': 'alpine'}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=1
let g:items = [{'word': 'alto', 'info': ''}, {'word': 'also'}, {'word': 'alps'}, {'word': 'altar', 'info': ''}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
let g:items = [{'word': 'also', 'info': ''}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=2
let g:items = [{'word': 'alto', 'info': 'one line'}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': 'one line'}, {'word': 'also', 'info': "x\n"}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=20
let g:items = [{'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also'}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=20
let g:items = [{'word': 'alpha', 'info': "x\n"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=0
let g:items = [{'word': 'altar', 'info': "\tTab\nend"}, {'word': 'alps', 'info': ''}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=0
let g:items = [{'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': ''}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=5
let g:items = [{'word': 'alps', 'info': ''}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=5
let g:items = [{'word': 'alpine', 'info': "x\n"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=0
let g:items = [{'word': 'alpine', 'info': 'one line'}, {'word': 'alpha'}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=20
let g:items = [{'word': 'alpha'}, {'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
let g:items = [{'word': 'alpha', 'info': ''}, {'word': 'altar'}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=2
let g:items = [{'word': 'also', 'info': ''}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': 'one line'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alto'}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=2
let g:items = [{'word': 'alpine', 'info': "x\n"}, {'word': 'alpha'}, {'word': 'alto', 'info': 'one line'}, {'word': 'also', 'info': 'one line'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps'}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=2
let g:items = [{'word': 'alpha'}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': 'one line'}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=20
let g:items = [{'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': "x\n"}, {'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': "two\nlines"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=20
let g:items = [{'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=2
let g:items = [{'word': 'alto'}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'alpine', 'info': 'one line'}, {'word': 'alpha'}, {'word': 'alps', 'info': "\tTab\nend"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=1
let g:items = [{'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=0
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'also', 'info': "x\n"}, {'word': 'alpha', 'info': 'one line'}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps', 'info': "two\nlines"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=0
let g:items = [{'word': 'altar', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': "x\n"}, {'word': 'alto', 'info': 'one line'}, {'word': 'alpine', 'info': 'one line'}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
let g:items = [{'word': 'alps'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=5
let g:items = [{'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': "two\nlines"}, {'word': 'alto', 'info': "x\n"}, {'word': 'alps', 'info': "x\n"}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=20
let g:items = [{'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': "two\nlines"}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': "two\nlines"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=1
let g:items = [{'word': 'altar', 'info': 'one line'}, {'word': 'alps', 'info': ''}, {'word': 'alpha', 'info': "two\nlines"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=0
let g:items = [{'word': 'alpine', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': 'one line'}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha'}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=5
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'alto'}, {'word': 'altar', 'info': "x\n"}, {'word': 'also'}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=20
let g:items = [{'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha'}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=2
let g:items = [{'word': 'alto'}, {'word': 'alpine', 'info': ''}, {'word': 'alps', 'info': "x\n"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=2
let g:items = [{'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=2
let g:items = [{'word': 'alpine', 'info': "a\nb\nc\nd\ne"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=2
let g:items = [{'word': 'alpha'}, {'word': 'altar'}, {'word': 'also'}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=1
let g:items = [{'word': 'altar', 'info': ''}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
let g:items = [{'word': 'altar'}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=20
let g:items = [{'word': 'alps', 'info': "two\nlines"}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alpine', 'info': "a\nb\nc\nd\ne"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
let g:items = [{'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': ''}, {'word': 'alto', 'info': 'one line'}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alpha', 'info': ''}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=20
let g:items = [{'word': 'alpha'}, {'word': 'also'}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alto', 'info': 'one line'}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar', 'info': "two\nlines"}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alpha', 'info': 'one line'}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'also'}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=2
let g:items = [{'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=1
let g:items = [{'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'altar'}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
let g:items = [{'word': 'alto'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=2
let g:items = [{'word': 'alpine', 'info': "a\nb\nc\nd\ne"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=2
let g:items = [{'word': 'altar'}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
let g:items = [{'word': 'alto'}, {'word': 'altar'}, {'word': 'also', 'info': 'one line'}, {'word': 'alps', 'info': "x\n"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=2
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'alto', 'info': "\tTab\nend"}, {'word': 'alps', 'info': "two\nlines"}, {'word': 'also', 'info': "two\nlines"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=2
let g:items = [{'word': 'alpine', 'info': "x\n"}, {'word': 'alpha', 'info': 'one line'}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'alps', 'info': "\tTab\nend"}, {'word': 'also', 'info': 'one line'}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=2
let g:items = [{'word': 'alps'}, {'word': 'also', 'info': 'one line'}, {'word': 'alpha'}, {'word': 'alto', 'info': "x\n"}, {'word': 'alpine', 'info': ''}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=0
let g:items = [{'word': 'altar', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': "x\n"}, {'word': 'also', 'info': 'one line'}, {'word': 'alto', 'info': "\tTab\nend"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=1
let g:items = [{'word': 'alto', 'info': "two\nlines"}, {'word': 'alpine'}, {'word': 'alps', 'info': 'one line'}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alpha', 'info': ''}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=1
let g:items = [{'word': 'alpine', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=2
let g:items = [{'word': 'alps', 'info': "two\nlines"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=0
let g:items = [{'word': 'alps', 'info': 'one line'}, {'word': 'altar', 'info': 'one line'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=20
let g:items = [{'word': 'altar', 'info': ''}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': "two\nlines"}, {'word': 'alto', 'info': "x\n"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=0
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'altar', 'info': "a\nb\nc\nd\ne"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=5
let g:items = [{'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': 'one line'}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps', 'info': "two\nlines"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
let g:items = [{'word': 'altar', 'info': "x\n"}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
let g:items = [{'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=20
let g:items = [{'word': 'alpine'}, {'word': 'altar', 'info': "\tTab\nend"}, {'word': 'also', 'info': ''}, {'word': 'alps'}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=2
let g:items = [{'word': 'alto'}, {'word': 'altar'}, {'word': 'alpine', 'info': "x\n"}, {'word': 'alps'}, {'word': 'also', 'info': 'one line'}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
let g:items = [{'word': 'alpha', 'info': "two\nlines"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=1
let g:items = [{'word': 'alto', 'info': "x\n"}, {'word': 'alpine', 'info': "x\n"}, {'word': 'also', 'info': "x\n"}, {'word': 'alps', 'info': 'one line'}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=5
let g:items = [{'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps', 'info': ''}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar', 'info': "\tTab\nend"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=20
let g:items = [{'word': 'alpha'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=0
let g:items = [{'word': 'also'}, {'word': 'alpine', 'info': "x\n"}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': 'one line'}, {'word': 'alps', 'info': "x\n"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
let g:items = [{'word': 'alto', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine'}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=1
let g:items = [{'word': 'alpine'}, {'word': 'alps', 'info': "x\n"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=1
let g:items = [{'word': 'alto', 'info': 'one line'}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=2
let g:items = [{'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps', 'info': "two\nlines"}, {'word': 'altar', 'info': "a\nb\nc\nd\ne"}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=20
let g:items = [{'word': 'alps'}, {'word': 'alpha', 'info': 'one line'}, {'word': 'also'}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=5
let g:items = [{'word': 'alto', 'info': "a\nb\nc\nd\ne"}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}, {'word': 'also', 'info': "x\n"}, {'word': 'altar', 'info': 'one line'}, {'word': 'alpha'}, {'word': 'alpine'}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=20
let g:items = [{'word': 'alto', 'info': 'one line'}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps'}, {'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine', 'info': ''}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=0
let g:items = [{'word': 'altar', 'info': 'one line'}, {'word': 'alps', 'info': ''}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
let g:items = [{'word': 'alto'}, {'word': 'also', 'info': "two\nlines"}, {'word': 'altar', 'info': ''}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=0
let g:items = [{'word': 'also', 'info': ''}, {'word': 'alto'}, {'word': 'alpha', 'info': ''}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=0
let g:items = [{'word': 'alpine', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto'}, {'word': 'altar'}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
let g:items = [{'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': "x\n"}, {'word': 'also', 'info': "two\nlines"}, {'word': 'altar', 'info': 'one line'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=20
let g:items = [{'word': 'alto'}, {'word': 'altar', 'info': "x\n"}, {'word': 'alps', 'info': "two\nlines"}, {'word': 'also', 'info': "\tTab\nend"}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=20
let g:items = [{'word': 'alto', 'info': ''}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=20
let g:items = [{'word': 'alps', 'info': "x\n"}, {'word': 'alpha', 'info': "\tTab\nend"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=20
let g:items = [{'word': 'alps', 'info': "a\nb\nc\nd\ne"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
let g:items = [{'word': 'altar', 'info': 'one line'}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=1
let g:items = [{'word': 'alpine'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=0
let g:items = [{'word': 'altar', 'info': 'one line'}, {'word': 'alps', 'info': "x\n"}, {'word': 'alto'}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=20
let g:items = [{'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'also', 'info': "x\n"}, {'word': 'altar', 'info': "two\nlines"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=20
let g:items = [{'word': 'altar'}, {'word': 'alpine', 'info': ''}, {'word': 'alps'}, {'word': 'alto', 'info': "x\n"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=2
let g:items = [{'word': 'alto', 'info': "x\n"}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine'}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=2
let g:items = [{'word': 'alto', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar'}, {'word': 'also', 'info': 'one line'}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=1
let g:items = [{'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': "x\n"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=2
let g:items = [{'word': 'alto', 'info': "x\n"}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=2
let g:items = [{'word': 'alpha'}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'altar'}, {'word': 'alto', 'info': 'one line'}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=2
let g:items = [{'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=0
let g:items = [{'word': 'alpha', 'info': 'one line'}, {'word': 'also'}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=2
let g:items = [{'word': 'alpine'}, {'word': 'altar', 'info': "two\nlines"}, {'word': 'alps', 'info': "two\nlines"}, {'word': 'alpha', 'info': "\tTab\nend"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
let g:items = [{'word': 'alpha', 'info': 'one line'}, {'word': 'alto'}, {'word': 'alps'}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=5
let g:items = [{'word': 'alpine'}, {'word': 'alpha', 'info': "x\n"}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=0
let g:items = [{'word': 'also', 'info': ''}, {'word': 'alps', 'info': "x\n"}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alto', 'info': "\tTab\nend"}, {'word': 'alpine'}, {'word': 'alpha'}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=5
let g:items = [{'word': 'alps'}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'also'}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=1
let g:items = [{'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar'}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'also', 'info': "two\nlines"}, {'word': 'alto'}, {'word': 'altar', 'info': "x\n"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=2
let g:items = [{'word': 'alpine', 'info': "x\n"}, {'word': 'also', 'info': 'one line'}, {'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'alto', 'info': ''}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alpha', 'info': "a\nb\nc\nd\ne"}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=5
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}, {'word': 'altar'}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
let g:items = [{'word': 'also', 'info': ''}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
let g:items = [{'word': 'also'}, {'word': 'altar', 'info': "\tTab\nend"}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': 'one line'}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
let g:items = [{'word': 'alpha', 'info': "x\n"}, {'word': 'alpine', 'info': "x\n"}, {'word': 'alps', 'info': 'one line'}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=20
let g:items = [{'word': 'alpine', 'info': "x\n"}, {'word': 'alps'}, {'word': 'also'}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=5
let g:items = [{'word': 'alpine', 'info': "a\nb\nc\nd\ne"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=5
let g:items = [{'word': 'also', 'info': "x\n"}, {'word': 'alpine', 'info': "\tTab\nend"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
let g:items = [{'word': 'alto', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar'}, {'word': 'alps', 'info': ''}, {'word': 'alpha', 'info': 'one line'}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=0
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'alps', 'info': "two\nlines"}, {'word': 'altar'}, {'word': 'alto', 'info': "x\n"}, {'word': 'also'}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=0
let g:items = [{'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': 'one line'}, {'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'also', 'info': "x\n"}, {'word': 'alps'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
let g:items = [{'word': 'alpha', 'info': "two\nlines"}, {'word': 'alps', 'info': "x\n"}, {'word': 'alpine', 'info': "x\n"}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=20
let g:items = [{'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': ''}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
let g:items = [{'word': 'also', 'info': "x\n"}, {'word': 'altar', 'info': ''}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alpha', 'info': "two\nlines"}, {'word': 'alpine', 'info': 'one line'}, {'word': 'alto', 'info': ''}, {'word': 'alps', 'info': 'one line'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=2
let g:items = [{'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': ''}, {'word': 'alto', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': "two\nlines"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=1
let g:items = [{'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps'}, {'word': 'alpha'}, {'word': 'altar', 'info': "two\nlines"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=2
let g:items = [{'word': 'alpine', 'info': "two\nlines"}, {'word': 'alpha', 'info': "\tTab\nend"}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=20
let g:items = [{'word': 'alto', 'info': "x\n"}, {'word': 'altar'}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': "x\n"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=1
let g:items = [{'word': 'altar', 'info': "x\n"}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=2
let g:items = [{'word': 'also', 'info': "x\n"}, {'word': 'altar', 'info': "two\nlines"}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': ''}, {'word': 'alpine', 'info': "two\nlines"}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=1
let g:items = [{'word': 'altar'}, {'word': 'alps', 'info': "two\nlines"}, {'word': 'alto', 'info': 'one line'}, {'word': 'also'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
let g:items = [{'word': 'alpine'}, {'word': 'alps', 'info': 'one line'}, {'word': 'altar', 'info': "two\nlines"}, {'word': 'alto', 'info': 'one line'}, {'word': 'alpha', 'info': "two\nlines"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=20
let g:items = [{'word': 'alpha', 'info': ''}, {'word': 'altar', 'info': 'one line'}, {'word': 'alto', 'info': "x\n"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=20
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}, {'word': 'altar', 'info': 'one line'}, {'word': 'alpine', 'info': 'one line'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=0
let g:items = [{'word': 'also', 'info': 'one line'}, {'word': 'alpine', 'info': 'one line'}, {'word': 'alps'}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=20
let g:items = [{'word': 'alps', 'info': 'one line'}, {'word': 'altar', 'info': ''}, {'word': 'alpha', 'info': ''}, {'word': 'alpine', 'info': "x\n"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=1
let g:items = [{'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar'}, {'word': 'alps'}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=1
let g:items = [{'word': 'also'}, {'word': 'alps'}, {'word': 'altar'}, {'word': 'alpha', 'info': ''}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
let g:items = [{'word': 'altar', 'info': 'one line'}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
let g:items = [{'word': 'alto', 'info': "two\nlines"}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'alpine'}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=0
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'alps', 'info': 'one line'}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
let g:items = [{'word': 'alpha'}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=1
let g:items = [{'word': 'alps'}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': "x\n"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=5
let g:items = [{'word': 'alps'}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': "x\n"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
let g:items = [{'word': 'also', 'info': 'one line'}, {'word': 'alpine'}, {'word': 'alto', 'info': ''}, {'word': 'altar', 'info': 'one line'}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=1
let g:items = [{'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine'}, {'word': 'alpha', 'info': "two\nlines"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=1
let g:items = [{'word': 'alps'}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=1
let g:items = [{'word': 'alpine', 'info': "two\nlines"}, {'word': 'altar', 'info': 'one line'}, {'word': 'alps', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': "a\nb\nc\nd\ne"}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
let g:items = [{'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps', 'info': "two\nlines"}, {'word': 'altar', 'info': "two\nlines"}, {'word': 'alpine', 'info': 'one line'}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=20
let g:items = [{'word': 'alto'}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar', 'info': ''}, {'word': 'alpha'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alpine'}, {'word': 'alto', 'info': ''}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar'}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
let g:items = [{'word': 'altar'}, {'word': 'alto', 'info': "two\nlines"}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=1
let g:items = [{'word': 'also', 'info': "x\n"}, {'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'altar'}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=2
let g:items = [{'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar'}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
let g:items = [{'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
let g:items = [{'word': 'alto'}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=1
let g:items = [{'word': 'alpha', 'info': ''}, {'word': 'alto', 'info': ''}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=0
let g:items = [{'word': 'also', 'info': ''}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': 'one line'}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=1
let g:items = [{'word': 'altar', 'info': "\tTab\nend"}, {'word': 'also'}, {'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': "\tTab\nend"}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
let g:items = [{'word': 'altar'}, {'word': 'alpha', 'info': ''}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=1
let g:items = [{'word': 'also'}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': ''}, {'word': 'alpine', 'info': ''}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=2
let g:items = [{'word': 'alto', 'info': "two\nlines"}, {'word': 'also'}, {'word': 'alps', 'info': "x\n"}, {'word': 'alpine', 'info': ''}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=1
let g:items = [{'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=5
let g:items = [{'word': 'alto', 'info': 'one line'}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=2
let g:items = [{'word': 'also'}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar'}, {'word': 'alto', 'info': 'one line'}, {'word': 'alpine'}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=2
let g:items = [{'word': 'alps', 'info': "two\nlines"}, {'word': 'also'}, {'word': 'alpine'}, {'word': 'alpha'}, {'word': 'altar', 'info': "x\n"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=2
let g:items = [{'word': 'altar'}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
let g:items = [{'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=20
let g:items = [{'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': "x\n"}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps', 'info': "\tTab\nend"}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alpine', 'info': "two\nlines"}, {'word': 'alps', 'info': ''}, {'word': 'alpha'}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=0
let g:items = [{'word': 'alto', 'info': 'one line'}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=1
let g:items = [{'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine', 'info': "two\nlines"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=20
let g:items = [{'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': "\tTab\nend"}, {'word': 'alpha'}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'alps', 'info': ''}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
let g:items = [{'word': 'alto', 'info': "x\n"}, {'word': 'alpine', 'info': ''}, {'word': 'alpha', 'info': 'one line'}, {'word': 'also'}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
let g:items = [{'word': 'alpha'}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'alpine'}, {'word': 'altar'}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=5
let g:items = [{'word': 'altar', 'info': "x\n"}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'alto', 'info': "two\nlines"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=2
let g:items = [{'word': 'alpine', 'info': 'one line'}, {'word': 'altar', 'info': "two\nlines"}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': "\tTab\nend"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=2
let g:items = [{'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'also', 'info': "x\n"}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine'}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=5
let g:items = [{'word': 'alps', 'info': "x\n"}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
let g:items = [{'word': 'alpine', 'info': 'one line'}, {'word': 'alto', 'info': "x\n"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=1
let g:items = [{'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar', 'info': 'one line'}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=20
let g:items = [{'word': 'altar', 'info': "two\nlines"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=0
let g:items = [{'word': 'also', 'info': "x\n"}, {'word': 'alps'}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alto', 'info': "two\nlines"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
let g:items = [{'word': 'also'}, {'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'alpine', 'info': "two\nlines"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=0
let g:items = [{'word': 'alpine', 'info': 'one line'}, {'word': 'altar'}, {'word': 'alps'}, {'word': 'alpha', 'info': ''}, {'word': 'also', 'info': 'one line'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=5
let g:items = [{'word': 'alto', 'info': ''}, {'word': 'alpine', 'info': "two\nlines"}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=1
let g:items = [{'word': 'alto'}, {'word': 'alpha', 'info': "two\nlines"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
let g:items = [{'word': 'alpha', 'info': "x\n"}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'alto'}, {'word': 'alps', 'info': "\tTab\nend"}, {'word': 'alpine', 'info': "\tTab\nend"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=5
let g:items = [{'word': 'alpine', 'info': "x\n"}, {'word': 'altar', 'info': "two\nlines"}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
let g:items = [{'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': ''}, {'word': 'altar'}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=1
let g:items = [{'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
let g:items = [{'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
let g:items = [{'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': "x\n"}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar'}, {'word': 'alpine', 'info': "two\nlines"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
let g:items = [{'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': 'one line'}, {'word': 'alto', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': ''}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=20
let g:items = [{'word': 'altar', 'info': "two\nlines"}, {'word': 'alpine', 'info': "\tTab\nend"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=5
let g:items = [{'word': 'alpha', 'info': "x\n"}, {'word': 'alto', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar'}, {'word': 'alpine', 'info': "two\nlines"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=1
let g:items = [{'word': 'altar', 'info': 'one line'}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'also', 'info': "x\n"}, {'word': 'alpine', 'info': ''}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=20
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'altar'}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=2
let g:items = [{'word': 'alto', 'info': "\tTab\nend"}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=1
let g:items = [{'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps', 'info': "\tTab\nend"}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=5
let g:items = [{'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': "x\n"}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': "x\n"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
let g:items = [{'word': 'altar', 'info': ''}, {'word': 'alps', 'info': 'one line'}, {'word': 'alpha', 'info': "\tTab\nend"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=1
let g:items = [{'word': 'alps', 'info': "a\nb\nc\nd\ne"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=2
let g:items = [{'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': ''}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=5
let g:items = [{'word': 'also', 'info': ''}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'alpine', 'info': 'one line'}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=0
let g:items = [{'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': 'one line'}, {'word': 'altar', 'info': "x\n"}, {'word': 'alps'}, {'word': 'alpha', 'info': "two\nlines"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=5
let g:items = [{'word': 'alps', 'info': "x\n"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=0
let g:items = [{'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': "two\nlines"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=0
let g:items = [{'word': 'alpine', 'info': 'one line'}, {'word': 'altar'}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
let g:items = [{'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine'}, {'word': 'altar', 'info': 'one line'}, {'word': 'also', 'info': ''}, {'word': 'alpha'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=1
let g:items = [{'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': "two\nlines"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=5
let g:items = [{'word': 'alps', 'info': 'one line'}, {'word': 'alto', 'info': 'one line'}, {'word': 'also', 'info': ''}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=20
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}, {'word': 'alpha'}, {'word': 'alto'}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
set pvh=2
let g:items = [{'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'alps'}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=2
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'alps', 'info': ''}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
let g:items = [{'word': 'alps'}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=5
let g:items = [{'word': 'alps'}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
let g:items = [{'word': 'also', 'info': "\tTab\nend"}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': 'one line'}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': "\tTab\nend"}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=5
let g:items = [{'word': 'alto'}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=1
let g:items = [{'word': 'alps'}, {'word': 'alpine', 'info': "two\nlines"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'altar'}, {'word': 'alpine', 'info': "two\nlines"}, {'word': 'alto', 'info': ''}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=5
let g:items = [{'word': 'alpha'}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
let g:items = [{'word': 'alps'}, {'word': 'also', 'info': 'one line'}, {'word': 'alpha'}, {'word': 'alpine', 'info': ''}, {'word': 'altar'}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=20
let g:items = [{'word': 'alto'}, {'word': 'alpha'}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=1
let g:items = [{'word': 'altar', 'info': "two\nlines"}, {'word': 'alps', 'info': ''}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=5
let g:items = [{'word': 'also', 'info': "two\nlines"}, {'word': 'alto', 'info': "two\nlines"}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alto', 'info': "two\nlines"}, {'word': 'also', 'info': "x\n"}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'alpine'}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=5
let g:items = [{'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=2
let g:items = [{'word': 'alpha', 'info': "two\nlines"}, {'word': 'also', 'info': 'one line'}, {'word': 'alps', 'info': 'one line'}, {'word': 'alto'}, {'word': 'altar', 'info': "x\n"}]
set splitbelow
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd P
echo winnr() &pvw win_gettype()
wincmd p
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=20
let g:items = [{'word': 'alps', 'info': 'one line'}, {'word': 'altar'}, {'word': 'alto'}, {'word': 'also', 'info': "two\nlines"}, {'word': 'alpine', 'info': ''}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
let g:items = [{'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine'}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'alpha', 'info': ''}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=5
let g:items = [{'word': 'alpha', 'info': "two\nlines"}, {'word': 'altar'}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=5
let g:items = [{'word': 'also', 'info': "\tTab\nend"}, {'word': 'altar'}, {'word': 'alpine', 'info': "x\n"}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'alps'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=0
let g:items = [{'word': 'also'}, {'word': 'alps', 'info': "\tTab\nend"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=5
let g:items = [{'word': 'alps', 'info': 'one line'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=1
let g:items = [{'word': 'alpine', 'info': "x\n"}, {'word': 'alto'}, {'word': 'also'}, {'word': 'alps', 'info': ''}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
let g:items = [{'word': 'alto', 'info': 'one line'}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=5
let g:items = [{'word': 'alpha'}, {'word': 'altar', 'info': "x\n"}, {'word': 'alps', 'info': ''}, {'word': 'alpine', 'info': "x\n"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,longest,preview
set pvh=0
let g:items = [{'word': 'alpha', 'info': 'one line'}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pedit Xpvfile
echo winnr('$') winnr()
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=5
let g:items = [{'word': 'alpine', 'info': "two\nlines"}, {'word': 'alto', 'info': "\tTab\nend"}]
split
wincmd j
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose!
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
set pvh=1
let g:items = [{'word': 'alps', 'info': "two\nlines"}]
new
set pvw
wincmd p
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
set pvw
echo &pvw
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview,noselect
let g:items = [{'word': 'alpha'}]
5split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
wincmd z
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,noinsert,preview
set pvh=1
let g:items = [{'word': 'also', 'info': "\tTab\nend"}, {'word': 'altar', 'info': ''}, {'word': 'alps', 'info': "x\n"}, {'word': 'alpine'}, {'word': 'alto', 'info': "\tTab\nend"}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pbuffer 1
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone
let g:items = [{'word': 'also', 'info': "x\n"}, {'word': 'alps'}, {'word': 'alpha', 'info': "\tTab\nend"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
pclose
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menu,preview
set pvh=5
let g:items = [{'word': 'also', 'info': 'one line'}, {'word': 'alps', 'info': "two\nlines"}, {'word': 'alpine', 'info': "x\n"}, {'word': 'alto'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=preview
set pvh=1
let g:items = [{'word': 'alps', 'info': "x\n"}, {'word': 'alpine', 'info': ''}, {'word': 'alto', 'info': 'one line'}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'alpha'}]
pedit Xpvfile
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
set pvh=20
let g:items = [{'word': 'alps', 'info': 'one line'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})
  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})
  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]
  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
call writefile(['pv one', 'pv two'], 'Xpvfile')
set cot=menuone,preview
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': "\tTab\nend"}, {'word': 'alto', 'info': "x\n"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set pvw
split
set pvw
echo &pvw
wincmd p
echo &pvw &g:pvw
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set pvw
split
let &pvw = 1
echo &pvw
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
split
set pvw
wincmd p
setlocal pvw
echo &pvw
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set pvw
split
setglobal pvw
echo &g:pvw &pvw
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set pvh=-3
echo &pvh
set pvh=0
echo &pvh
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
wincmd P
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
pclose
echo winnr('$')
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
pedit Xpvfile
echo winnr('$') winnr() winheight(1) winheight(2) getwinvar(1, '&pvw')
wincmd P
echo winnr() bufname()
pclose
echo winnr('$')
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set pvh=4
pedit Xpvfile
echo winheight(1)
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set pvh=0
pedit Xpvfile
echo winheight(1) winheight(2)
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
pedit +2 Xpvfile
echo winnr() line('.')
wincmd P
echo line('.')
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
pedit Xpvfile
pedit
echo winnr('$') winnr()
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
badd Xpvfile
pbuffer Xpvfile
echo winnr('$') bufname(winbufnr(1))
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
pedit Xpvfile
split
pclose
echo winnr('$') winnr()
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
pedit Xpvfile
wincmd P
close
echo winnr('$') winnr() &pvw
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
pedit Xpvfile
wincmd P
split
echo winnr('$') winnr() &pvw
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
pedit Xpvfile
wincmd P
enew
echo &pvw
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
pedit Xpvfile
1wincmd w
only
echo winnr('$')
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
vertical pedit Xpvfile
echo winwidth(1) winheight(1)
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set splitbelow
pedit Xpvfile
echo getwinvar(2, '&pvw')
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
split
pedit Xpvfile
wincmd j
wincmd j
close
echo winnr() getwinvar(winnr(), '&pvw')
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
pedit Xpvfile
set cot=menuone,preview cfu=CF
let g:items = [{'word': 'alpha', 'info': 'x'}]
call setline(1, ['al'])
silent call feedkeys("A\<C-X>\<C-U>\<Esc>", 'xt')
echo bufloaded(2) bufnr('$') &hidden
echo 'x'
pedit Xpvfile
echo bufloaded(2) winnr('$')
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set nohidden
pedit Xpvfile
set cot=menuone,preview cfu=CF
let g:items = [{'word': 'alpha', 'info': 'x'}]
call setline(1, ['al'])
silent call feedkeys("A\<C-X>\<C-U>\<Esc>", 'xt')
echo bufloaded(2) bufnr('$')
echo 'x'
pedit Xpvfile
echo bufloaded(2) winnr('$')
"---
set nonu noru nosc
let g:ev = []
call writefile(['pv one', 'pv two'], 'Xpvfile')
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
edit Xpvfile
enew
echo 'x'
edit Xpvfile
echo 'y'
