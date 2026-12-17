set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'also', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'altar', 'info': "two\nlines"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alto', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps'}, {'word': 'also', 'info': "x\n"}, {'word': 'alpine', 'info': "two\nlines"}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alpha'}, {'word': 'alps', 'info': "\tTab\nend"}, {'word': 'altar', 'info': "two\nlines"}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alps'}]
set nowrap
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alto', 'info': "two\nlines"}, {'word': 'alps', 'info': 'one line'}, {'word': 'alpine', 'info': "two\nlines"}]
split
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'altar', 'info': 'one line'}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
vsplit
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alto', 'info': "two\nlines"}, {'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alps', 'info': '日本語の情報'}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}]
set columns=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}, {'word': 'alpine', 'info': '日本語の情報'}, {'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpha'}, {'word': 'also', 'info': '日本語の情報'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpha', 'info': '日本語の情報'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'also', 'info': 'one line'}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}]
set lines=10
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar', 'info': "\tTab\nend"}, {'word': 'alps'}, {'word': 'alpine', 'info': "two\nlines"}, {'word': 'also', 'info': ''}]
vsplit
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': 'one line'}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar', 'info': "two\nlines"}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alps', 'info': "x\n"}, {'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': '日本語の情報'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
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
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpine', 'info': "x\n"}, {'word': 'alpha'}, {'word': 'altar', 'info': ''}]
split
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': "two\nlines"}, {'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
vsplit
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alps'}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'altar', 'info': ''}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alto', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': "x\n"}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'altar'}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alps', 'info': ''}, {'word': 'alto', 'info': 'one line'}, {'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'altar'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'alpine', 'info': "x\n"}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': 'one line'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpine', 'info': 'one line'}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'also'}, {'word': 'alto', 'info': "a\nb\nc\nd\ne"}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alpine', 'info': "x\n"}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'alps', 'info': '日本語の情報'}, {'word': 'also'}]
vsplit
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'altar'}, {'word': 'also', 'info': "two\nlines"}, {'word': 'alto', 'info': 'one line'}, {'word': 'alpine', 'info': '日本語の情報'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'alps'}, {'word': 'altar'}]
set nowrap
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': '日本語の情報'}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpha', 'info': "two\nlines"}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine'}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'alps', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alps', 'info': 'one line'}, {'word': 'alto', 'info': "\tTab\nend"}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}, {'word': 'also'}, {'word': 'altar', 'info': "x\n"}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'also', 'info': 'one line'}, {'word': 'alto', 'info': "x\n"}, {'word': 'alps'}]
set lines=10
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alpine'}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'alto'}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpine'}, {'word': 'alps', 'info': 'one line'}, {'word': 'alpha', 'info': 'one line'}, {'word': 'altar', 'info': "two\nlines"}, {'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alps'}, {'word': 'alpine'}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': '日本語の情報'}, {'word': 'also', 'info': "x\n"}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'also', 'info': ''}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar'}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpha'}, {'word': 'alps', 'info': "two\nlines"}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alto'}, {'word': 'altar', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpine', 'info': '日本語の情報'}, {'word': 'also', 'info': "x\n"}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'altar'}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alps'}, {'word': 'alto', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'alpine', 'info': 'one line'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpine', 'info': 'one line'}, {'word': 'altar', 'info': ''}, {'word': 'alto'}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': "x\n"}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alps', 'info': ''}, {'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alpine', 'info': "two\nlines"}, {'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': "two\nlines"}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alps', 'info': "x\n"}, {'word': 'also', 'info': ''}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alps', 'info': 'one line'}, {'word': 'alpine', 'info': "x\n"}, {'word': 'also', 'info': ''}, {'word': 'altar', 'info': "\tTab\nend"}, {'word': 'alto', 'info': '日本語の情報'}]
set columns=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alps', 'info': "two\nlines"}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set columns=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'also', 'info': '日本語の情報'}, {'word': 'alps', 'info': ''}, {'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alto', 'info': '日本語の情報'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alto', 'info': '日本語の情報'}, {'word': 'altar', 'info': '日本語の情報'}, {'word': 'alpine', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'altar', 'info': "x\n"}, {'word': 'alpha', 'info': 'one line'}, {'word': 'alps', 'info': '日本語の情報'}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'altar', 'info': "\tTab\nend"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alpine', 'info': ''}, {'word': 'altar', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'alto', 'info': 'one line'}, {'word': 'also'}]
set nowrap
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'alpine', 'info': '日本語の情報'}, {'word': 'alto', 'info': 'one line'}, {'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alto', 'info': ''}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpha'}, {'word': 'alpine', 'info': "two\nlines"}, {'word': 'alto'}, {'word': 'alps', 'info': '日本語の情報'}, {'word': 'also'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar', 'info': 'one line'}, {'word': 'alpha', 'info': "x\n"}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'alpine', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}]
set nowrap
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpine'}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}, {'word': 'alto', 'info': ''}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar', 'info': "a\nb\nc\nd\ne"}]
set columns=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'also', 'info': '日本語の情報'}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alps', 'info': ''}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'altar', 'info': '日本語の情報'}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps', 'info': "\tTab\nend"}, {'word': 'also'}, {'word': 'altar', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpha', 'info': "two\nlines"}]
vsplit
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar'}, {'word': 'alto', 'info': 'one line'}, {'word': 'alpine'}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alpine', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpha', 'info': "two\nlines"}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alps', 'info': "a\nb\nc\nd\ne"}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'altar'}, {'word': 'alto', 'info': "\tTab\nend"}, {'word': 'also'}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine'}, {'word': 'also'}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar', 'info': 'one line'}]
vsplit
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alpha'}, {'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine', 'info': "two\nlines"}, {'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alps'}]
split
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine', 'info': "x\n"}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alto'}, {'word': 'alpine'}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpine', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps'}, {'word': 'altar', 'info': "\tTab\nend"}, {'word': 'alpha'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alto', 'info': "two\nlines"}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar', 'info': "\tTab\nend"}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
split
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
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alto', 'info': "x\n"}, {'word': 'alps', 'info': '日本語の情報'}, {'word': 'alpha', 'info': 'one line'}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'also', 'info': "x\n"}, {'word': 'altar', 'info': 'one line'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alto', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': '日本語の情報'}, {'word': 'alpine', 'info': "two\nlines"}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alps', 'info': "two\nlines"}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': ''}, {'word': 'alto', 'info': ''}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'also', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': '日本語の情報'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alps', 'info': "two\nlines"}, {'word': 'alpine'}, {'word': 'also', 'info': '日本語の情報'}, {'word': 'alto', 'info': "a\nb\nc\nd\ne"}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'also', 'info': ''}, {'word': 'alpine', 'info': ''}, {'word': 'alps', 'info': "x\n"}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': ''}]
set lines=10
call setline(1, ['first', repeat(' ', 70) . 'al'])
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
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alps', 'info': "two\nlines"}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': "two\nlines"}]
set nowrap
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'altar', 'info': 'one line'}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alps', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'altar', 'info': '日本語の情報'}, {'word': 'alpha'}, {'word': 'alpine', 'info': "x\n"}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar'}, {'word': 'alto', 'info': "a\nb\nc\nd\ne"}, {'word': 'also'}, {'word': 'alpine', 'info': "x\n"}, {'word': 'alps'}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alto', 'info': 'one line'}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alto', 'info': "two\nlines"}]
set columns=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alpha', 'info': ''}, {'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alps', 'info': "two\nlines"}, {'word': 'altar', 'info': "x\n"}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'altar', 'info': "\tTab\nend"}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
set lines=10
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alps', 'info': "x\n"}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'also', 'info': ''}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alto', 'info': "\tTab\nend"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'also'}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'also'}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'alps', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'altar'}, {'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alps'}]
split
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alto', 'info': "\tTab\nend"}, {'word': 'also', 'info': "two\nlines"}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': 'one line'}, {'word': 'alto'}, {'word': 'alpine'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'alto', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar', 'info': "two\nlines"}, {'word': 'alps'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alps'}, {'word': 'alpha'}, {'word': 'also'}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alps'}, {'word': 'altar', 'info': "x\n"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': "two\nlines"}]
set nowrap
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alpha'}, {'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpine', 'info': ''}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'also', 'info': '日本語の情報'}, {'word': 'alps', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpine', 'info': "x\n"}, {'word': 'alpha'}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpine', 'info': ''}]
vsplit
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'also', 'info': "\tTab\nend"}, {'word': 'alto', 'info': '日本語の情報'}, {'word': 'altar', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alpine'}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alto', 'info': 'one line'}, {'word': 'altar', 'info': ''}]
split
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alto', 'info': 'one line'}, {'word': 'alpine'}, {'word': 'alpha'}, {'word': 'also', 'info': "x\n"}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'also', 'info': "x\n"}, {'word': 'alto', 'info': "x\n"}, {'word': 'alpha', 'info': "\tTab\nend"}]
set nowrap
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpine', 'info': "two\nlines"}, {'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alto', 'info': "\tTab\nend"}, {'word': 'alps', 'info': "two\nlines"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alpha', 'info': ''}, {'word': 'also', 'info': '日本語の情報'}, {'word': 'alto'}, {'word': 'alps', 'info': 'one line'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpha'}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'also', 'info': 'one line'}, {'word': 'alpine', 'info': ''}, {'word': 'alps', 'info': 'one line'}]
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
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alto', 'info': ''}, {'word': 'also', 'info': "two\nlines"}, {'word': 'altar'}, {'word': 'alpha', 'info': "x\n"}, {'word': 'alps'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alto', 'info': "x\n"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine'}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alto', 'info': '日本語の情報'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar'}]
set lines=10
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alps', 'info': "x\n"}, {'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'also', 'info': '日本語の情報'}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar', 'info': "two\nlines"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set nowrap
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alpha'}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
split
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alto', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps'}, {'word': 'alpha', 'info': "x\n"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine'}]
set pumwidth=40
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
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alpine', 'info': ''}, {'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'also', 'info': '日本語の情報'}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': ''}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alto', 'info': "\tTab\nend"}, {'word': 'alps', 'info': "x\n"}, {'word': 'also', 'info': 'one line'}]
split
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
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alto', 'info': "two\nlines"}, {'word': 'also', 'info': '日本語の情報'}, {'word': 'alpine'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': "x\n"}, {'word': 'altar', 'info': 'one line'}, {'word': 'also', 'info': "two\nlines"}, {'word': 'alto'}]
vsplit
call setline(1, ['first', repeat(' ', 70) . 'al'])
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
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'also', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': '日本語の情報'}, {'word': 'altar', 'info': ''}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'also'}, {'word': 'alps'}, {'word': 'alpine', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
split
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'also'}, {'word': 'alps'}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': '日本語の情報'}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'altar', 'info': "two\nlines"}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}, {'word': 'alto', 'info': 'one line'}, {'word': 'alpha'}, {'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'altar', 'info': 'one line'}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpine', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpha', 'info': "two\nlines"}, {'word': 'alpine', 'info': 'one line'}, {'word': 'alto', 'info': ''}, {'word': 'also', 'info': "x\n"}]
set lines=10
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
vsplit
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'altar', 'info': 'one line'}, {'word': 'alps', 'info': "two\nlines"}]
split
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpha', 'info': 'one line'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'altar', 'info': 'one line'}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'also', 'info': "x\n"}]
set columns=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alps', 'info': "two\nlines"}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': ''}]
set lines=10
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alpha', 'info': '日本語の情報'}, {'word': 'alps', 'info': '日本語の情報'}, {'word': 'alpine', 'info': '日本語の情報'}, {'word': 'altar', 'info': "x\n"}]
set nowrap
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'altar'}, {'word': 'also', 'info': "two\nlines"}, {'word': 'alps', 'info': "x\n"}, {'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alto', 'info': '日本語の情報'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpha', 'info': '日本語の情報'}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': 'one line'}, {'word': 'alps'}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpha'}, {'word': 'also'}, {'word': 'alto', 'info': '日本語の情報'}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'also', 'info': "x\n"}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': "\tTab\nend"}, {'word': 'alto', 'info': '日本語の情報'}, {'word': 'altar', 'info': 'one line'}]
set lines=10
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'altar', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'also', 'info': 'one line'}, {'word': 'alpine'}, {'word': 'alto', 'info': "two\nlines"}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'also'}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar'}, {'word': 'alpine', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'altar', 'info': "x\n"}, {'word': 'alpine'}, {'word': 'alto'}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'altar', 'info': ''}, {'word': 'alpine', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alps', 'info': ''}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'also'}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': "two\nlines"}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alpha', 'info': ''}, {'word': 'also', 'info': ''}]
set columns=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alps', 'info': 'one line'}, {'word': 'alto', 'info': ''}, {'word': 'altar', 'info': ''}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': "two\nlines"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'alpine'}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'alps'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alto'}, {'word': 'altar', 'info': 'one line'}, {'word': 'alpine', 'info': "two\nlines"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alps'}, {'word': 'alpha'}, {'word': 'alto', 'info': '日本語の情報'}, {'word': 'also', 'info': ''}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': '日本語の情報'}, {'word': 'alpine'}, {'word': 'alps', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
set lines=10
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alps', 'info': "x\n"}, {'word': 'altar', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alps'}, {'word': 'alpine', 'info': 'one line'}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alto', 'info': "x\n"}, {'word': 'also', 'info': 'one line'}, {'word': 'altar', 'info': "x\n"}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar', 'info': "\tTab\nend"}, {'word': 'alto', 'info': ''}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine'}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpha', 'info': "x\n"}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'altar', 'info': ''}, {'word': 'alpine', 'info': "x\n"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'altar'}, {'word': 'alpine', 'info': "x\n"}, {'word': 'also', 'info': "\tTab\nend"}]
vsplit
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar', 'info': "\tTab\nend"}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'also', 'info': "\tTab\nend"}, {'word': 'alps', 'info': 'one line'}, {'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpine', 'info': '日本語の情報'}, {'word': 'altar', 'info': '日本語の情報'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'altar'}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpha', 'info': '日本語の情報'}, {'word': 'alto'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alto', 'info': ''}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}]
vsplit
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'also', 'info': "\tTab\nend"}, {'word': 'alto', 'info': "x\n"}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alps', 'info': "two\nlines"}]
set columns=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpine', 'info': 'one line'}, {'word': 'altar', 'info': "two\nlines"}, {'word': 'also', 'info': ''}, {'word': 'alpha', 'info': '日本語の情報'}, {'word': 'alto'}]
set lines=10
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'also', 'info': "x\n"}, {'word': 'alps'}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alps', 'info': '日本語の情報'}, {'word': 'alpine', 'info': '日本語の情報'}, {'word': 'alpha'}, {'word': 'alto', 'info': 'one line'}, {'word': 'also', 'info': '日本語の情報'}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'also', 'info': "\tTab\nend"}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': ''}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'also', 'info': '日本語の情報'}, {'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'alpine'}, {'word': 'altar'}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
vsplit
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alps', 'info': '日本語の情報'}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'alps'}]
vsplit
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alto', 'info': "\tTab\nend"}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'alpine', 'info': "x\n"}, {'word': 'alps', 'info': "\tTab\nend"}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'also', 'info': "two\nlines"}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'altar', 'info': "x\n"}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'alps', 'info': 'one line'}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}, {'word': 'also', 'info': "x\n"}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'also'}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alps', 'info': "a\nb\nc\nd\ne"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'also', 'info': ''}, {'word': 'alps', 'info': 'one line'}]
split
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'alpine'}, {'word': 'alps'}, {'word': 'altar', 'info': '日本語の情報'}, {'word': 'alto'}]
set lines=10
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'also'}, {'word': 'alto', 'info': '日本語の情報'}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar'}]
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
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alps', 'info': "x\n"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpha', 'info': 'one line'}, {'word': 'alto', 'info': ''}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'altar'}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'also', 'info': '日本語の情報'}, {'word': 'altar', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}]
set nowrap
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'also', 'info': "x\n"}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'altar', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpine', 'info': 'one line'}, {'word': 'alpha', 'info': "\tTab\nend"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': "x\n"}, {'word': 'alpha', 'info': "\tTab\nend"}]
set columns=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar'}]
set lines=10
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto'}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set nowrap
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alto', 'info': "two\nlines"}, {'word': 'alps', 'info': '日本語の情報'}, {'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'altar'}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'altar', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': ''}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'also', 'info': '日本語の情報'}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'alto', 'info': 'one line'}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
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
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alto', 'info': 'one line'}]
set columns=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'altar', 'info': "\tTab\nend"}, {'word': 'also', 'info': ''}]
set lines=10
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alpha', 'info': '日本語の情報'}, {'word': 'alps', 'info': "two\nlines"}, {'word': 'alpine'}, {'word': 'alto', 'info': '日本語の情報'}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alto'}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': 'one line'}]
set nowrap
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alpha', 'info': ''}, {'word': 'alpine'}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': ''}, {'word': 'altar', 'info': "\tTab\nend"}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': "x\n"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'also'}, {'word': 'alps', 'info': ''}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
split
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': ''}]
set lines=10
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpine', 'info': '日本語の情報'}, {'word': 'alpha', 'info': ''}, {'word': 'altar', 'info': ''}, {'word': 'alto', 'info': 'one line'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set columns=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'also', 'info': '日本語の情報'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alto', 'info': "two\nlines"}, {'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': 'one line'}, {'word': 'alpine', 'info': "two\nlines"}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alpine', 'info': '日本語の情報'}, {'word': 'alps', 'info': '日本語の情報'}, {'word': 'also', 'info': ''}, {'word': 'alto', 'info': "\tTab\nend"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps', 'info': "x\n"}]
set nowrap
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'also'}, {'word': 'alto', 'info': '日本語の情報'}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set columns=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alto', 'info': "a\nb\nc\nd\ne"}]
set lines=10
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alps', 'info': "x\n"}, {'word': 'also', 'info': "two\nlines"}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'alpha'}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set columns=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alpine'}, {'word': 'also', 'info': '日本語の情報'}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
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
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alpine', 'info': "x\n"}, {'word': 'alto', 'info': ''}, {'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'also'}, {'word': 'altar', 'info': "x\n"}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps'}, {'word': 'alto', 'info': 'one line'}, {'word': 'alpha', 'info': '日本語の情報'}]
split
call setline(1, ['first', repeat(' ', 50) . 'al'])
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
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alto'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'altar', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpine', 'info': "x\n"}, {'word': 'also'}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpha'}, {'word': 'altar', 'info': "two\nlines"}, {'word': 'alpine', 'info': "x\n"}, {'word': 'alps', 'info': "two\nlines"}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alto', 'info': 'one line'}, {'word': 'alpine', 'info': 'one line'}, {'word': 'alpha', 'info': "x\n"}, {'word': 'also', 'info': ''}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alto'}, {'word': 'altar', 'info': ''}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alpine', 'info': ''}, {'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'also', 'info': "x\n"}, {'word': 'alpha', 'info': "x\n"}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alto', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps'}, {'word': 'alpha'}, {'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'also', 'info': 'one line'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'altar', 'info': "two\nlines"}, {'word': 'alpha', 'info': '日本語の情報'}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alto', 'info': "two\nlines"}, {'word': 'also', 'info': ''}, {'word': 'alps', 'info': '日本語の情報'}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'also', 'info': ''}, {'word': 'altar'}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alps'}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'also', 'info': "two\nlines"}, {'word': 'alpine', 'info': "two\nlines"}, {'word': 'alpha', 'info': ''}, {'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'altar', 'info': "a\nb\nc\nd\ne"}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'alto', 'info': 'one line'}, {'word': 'altar', 'info': ''}, {'word': 'alpha', 'info': "x\n"}]
set lines=10
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'altar', 'info': "two\nlines"}]
set pumwidth=40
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
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alto'}, {'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alps'}, {'word': 'alpha', 'info': ''}, {'word': 'altar', 'info': 'one line'}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alps'}, {'word': 'alpha', 'info': "two\nlines"}, {'word': 'alto', 'info': 'one line'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alpine', 'info': '日本語の情報'}, {'word': 'alps'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'altar', 'info': "\tTab\nend"}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'altar', 'info': "\tTab\nend"}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpha', 'info': "two\nlines"}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'altar'}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': 'one line'}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar', 'info': '日本語の情報'}, {'word': 'also', 'info': "x\n"}, {'word': 'alpine', 'info': "two\nlines"}, {'word': 'alpha', 'info': ''}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'also', 'info': "a\nb\nc\nd\ne"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alps', 'info': '日本語の情報'}, {'word': 'altar', 'info': "\tTab\nend"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set columns=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alps', 'info': ''}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': ''}, {'word': 'alps', 'info': '日本語の情報'}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto'}, {'word': 'altar', 'info': "a\nb\nc\nd\ne"}]
set nowrap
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
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alps'}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': "\tTab\nend"}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'also'}, {'word': 'altar'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alto', 'info': '日本語の情報'}, {'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpine'}, {'word': 'alps', 'info': "two\nlines"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpine', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'altar'}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpine'}, {'word': 'alps', 'info': 'one line'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpha', 'info': "two\nlines"}, {'word': 'alpine'}, {'word': 'altar', 'info': 'one line'}, {'word': 'alto', 'info': "\tTab\nend"}, {'word': 'alps', 'info': "x\n"}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alps', 'info': '日本語の情報'}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
split
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alto'}, {'word': 'altar'}, {'word': 'alpha'}, {'word': 'alps', 'info': "two\nlines"}, {'word': 'also', 'info': "\tTab\nend"}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alps', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpha', 'info': 'one line'}, {'word': 'altar', 'info': ''}, {'word': 'alpine', 'info': 'one line'}]
vsplit
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alto', 'info': '日本語の情報'}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'alpine', 'info': "x\n"}, {'word': 'alps', 'info': '日本語の情報'}]
vsplit
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alto', 'info': '日本語の情報'}, {'word': 'alpine'}, {'word': 'alps', 'info': "two\nlines"}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpine', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpha', 'info': '日本語の情報'}, {'word': 'also'}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'altar', 'info': 'one line'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alpha', 'info': "two\nlines"}, {'word': 'also', 'info': '日本語の情報'}, {'word': 'alto', 'info': ''}, {'word': 'alpine', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'also', 'info': "x\n"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alpine', 'info': "two\nlines"}, {'word': 'alto'}]
split
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpine', 'info': "x\n"}, {'word': 'alps', 'info': "x\n"}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alps'}, {'word': 'altar', 'info': ''}, {'word': 'also'}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': '日本語の情報'}, {'word': 'alpine'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<CR>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': 'one line'}, {'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
vsplit
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alps', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alps'}]
set nowrap
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alpine'}, {'word': 'also'}, {'word': 'altar', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alto'}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set lines=10
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<BS>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alpine', 'info': "two\nlines"}]
split
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alto', 'info': '日本語の情報'}, {'word': 'alps', 'info': 'one line'}, {'word': 'also', 'info': '日本語の情報'}, {'word': 'alpine', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'altar', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alto', 'info': '日本語の情報'}, {'word': 'alps'}]
split
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alpine', 'info': ''}, {'word': 'alto', 'info': ''}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'altar', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alpha', 'info': ''}, {'word': 'alto', 'info': "x\n"}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': 'one line'}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>x\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alto', 'info': 'one line'}, {'word': 'alpha', 'info': "x\n"}, {'word': 'alps', 'info': "\tTab\nend"}, {'word': 'also'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alto'}, {'word': 'alpha', 'info': "x\n"}, {'word': 'alps', 'info': "two\nlines"}, {'word': 'also', 'info': '日本語の情報'}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alpha', 'info': 'one line'}]
set nowrap
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
set columns=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<CR>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpine', 'info': "a\nb\nc\nd\ne"}]
split
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alps', 'info': ''}, {'word': 'altar'}, {'word': 'alpha', 'info': 'one line'}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}, {'word': 'alpine', 'info': 'one line'}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'altar', 'info': "\tTab\nend"}]
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-Y>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': "two\nlines"}, {'word': 'alpha', 'info': 'one line'}, {'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alto', 'info': "two\nlines"}, {'word': 'alpine', 'info': "a\nb\nc\nd\ne"}, {'word': 'alps', 'info': '日本語の情報'}, {'word': 'also', 'info': '日本語の情報'}, {'word': 'altar', 'info': "a\nb\nc\nd\ne"}]
split
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': 'one line'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpine', 'info': '日本語の情報'}, {'word': 'alto', 'info': ''}, {'word': 'alps', 'info': "x\n"}, {'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set nowrap
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone
let g:items = [{'word': 'alpha', 'info': "a\nb\nc\nd\ne"}]
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': ''}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<C-P>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,preview
let g:items = [{'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 2
let g:set_o = {}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<F3>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': 3}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<F3>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 1
let g:set_o = {'info': ''}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<C-N>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': "x\n"}, {'word': 'alpine', 'info': "\tTab\nend"}]
split
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = 1
let g:set_o = {'info': 3}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<F3>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,preview
let g:items = [{'word': 'alto', 'info': "a\nb\nc\nd\ne"}, {'word': 'also'}, {'word': 'alps', 'info': 'one line'}, {'word': 'alpine', 'info': "\tTab\nend"}]
set columns=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<F3>\<F2>\<C-P>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'altar', 'info': '日本語の情報'}, {'word': 'alto', 'info': "\tTab\nend"}, {'word': 'alps', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 1
let g:set_o = {'info': ''}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<C-P>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone
let g:items = [{'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = -1
let g:set_o = {'info': 'set info'}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'alto', 'info': "\tTab\nend"}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = -1
let g:set_o = {'info': 3}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'also'}]
vsplit
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'altar', 'info': ''}, {'word': 'alpha'}, {'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpine', 'info': "x\n"}]
set lines=10
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = 'x'
let g:set_o = {'info': ''}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<C-P>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'also', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar'}, {'word': 'alto', 'info': "x\n"}, {'word': 'alps', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': ''}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<C-N>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,preview
let g:items = [{'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine', 'info': "two\nlines"}]
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 2
let g:set_o = []
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<C-P>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone
let g:items = [{'word': 'alpine', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto', 'info': '日本語の情報'}, {'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set columns=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = 2
let g:set_o = {'info': ''}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<C-N>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,preview
let g:items = [{'word': 'alps', 'info': '日本語の情報'}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'alpha'}, {'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 'x'
let g:set_o = {'info': ''}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<F3>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'altar', 'info': ''}, {'word': 'also', 'info': "x\n"}]
set columns=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': 3}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpine'}]
set columns=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': 'set info'}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<F3>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alto', 'info': "two\nlines"}, {'word': 'alpha', 'info': '日本語の情報'}, {'word': 'alpine'}]
split
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 1
let g:set_o = {'nope': 1}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<C-P>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone
let g:items = [{'word': 'alpine'}, {'word': 'altar', 'info': "a\nb\nc\nd\ne"}]
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': 3}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<F3>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'also'}]
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = []
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<F3>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpha', 'info': '日本語の情報'}, {'word': 'alpine', 'info': '日本語の情報'}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = []
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<F3>\<F2>\<C-P>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'altar', 'info': '日本語の情報'}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': "two\nset lines"}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alps', 'info': ''}, {'word': 'alto', 'info': "two\nlines"}, {'word': 'alpha', 'info': "two\nlines"}]
set nowrap
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = -1
let g:set_o = {'info': 'set info'}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<F3>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'altar'}, {'word': 'also', 'info': '日本語の情報'}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = -1
let g:set_o = {'info': 3}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<F3>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'altar', 'info': ''}, {'word': 'alto', 'info': 'one line'}, {'word': 'also', 'info': "x\n"}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = 'x'
let g:set_o = {'nope': 1}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<F3>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'altar', 'info': 'one line'}, {'word': 'alps', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': "x\n"}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'alpine'}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = -1
let g:set_o = {'info': 'set info'}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alps', 'info': 'one line'}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'altar', 'info': "two\nlines"}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = 'x'
let g:set_o = {'nope': 1}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<C-P>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alpha', 'info': '日本語の情報'}, {'word': 'also'}, {'word': 'alpine', 'info': ''}, {'word': 'alps', 'info': '日本語の情報'}]
split
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alto', 'info': 'one line'}, {'word': 'alpha', 'info': '日本語の情報'}, {'word': 'alps', 'info': 'one line'}]
split
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 'x'
let g:set_o = {}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F2>\<C-P>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alto', 'info': ''}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'alpine'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': "two\nset lines"}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F3>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': "x\n"}, {'word': 'also', 'info': "two\nlines"}, {'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<F2>\<C-P>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alps'}, {'word': 'alpine', 'info': ''}]
split
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = -1
let g:set_o = {'nope': 1}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F3>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'altar'}, {'word': 'alpha', 'info': 'one line'}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 1
let g:set_o = {'info': "two\nset lines"}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'also'}]
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = []
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F3>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}]
set lines=10
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': 3}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'also', 'info': "two\nlines"}, {'word': 'altar', 'info': "two\nlines"}, {'word': 'alps'}]
vsplit
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': 'set info'}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpine'}, {'word': 'also', 'info': "x\n"}, {'word': 'alto'}, {'word': 'altar', 'info': "x\n"}]
vsplit
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 2
let g:set_o = {'info': 'set info'}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<F3>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'also', 'info': "x\n"}, {'word': 'alps', 'info': "a\nb\nc\nd\ne"}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = []
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F3>\<F2>\<C-P>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,preview
let g:items = [{'word': 'alpha', 'info': '日本語の情報'}]
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 2
let g:set_o = {}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<F3>\<F2>\<C-P>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpine'}, {'word': 'alps', 'info': "two\nlines"}, {'word': 'altar', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpha', 'info': ''}]
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 1
let g:set_o = {'info': "two\nset lines"}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<C-N>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alpine', 'info': "\tTab\nend"}, {'word': 'altar', 'info': "two\nlines"}, {'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'also'}, {'word': 'alps', 'info': '日本語の情報'}]
set columns=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = -1
let g:set_o = {'info': 3}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'alps', 'info': 'one line'}, {'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'also'}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = []
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<F3>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'alpine', 'info': ''}, {'word': 'altar', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'also', 'info': "two\nlines"}, {'word': 'alpha', 'info': '日本語の情報'}]
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 2
let g:set_o = {'info': ''}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'altar', 'info': ''}, {'word': 'also', 'info': '日本語の情報'}]
set nowrap
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = -1
let g:set_o = {'info': "two\nset lines"}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<F2>\<C-P>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alps'}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar'}]
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = -1
let g:set_o = {'info': 3}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<F3>\<F2>\<C-P>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpha', 'info': "two\nlines"}, {'word': 'altar', 'info': "x\n"}, {'word': 'alps', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = -1
let g:set_o = {'info': 3}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'altar', 'info': '日本語の情報'}, {'word': 'also', 'info': "x\n"}, {'word': 'alps'}, {'word': 'alto', 'info': 'one line'}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'nope': 1}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'also', 'info': "two\nlines"}, {'word': 'alps', 'info': 'one line'}, {'word': 'altar', 'info': "x\n"}, {'word': 'alpine'}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = 2
let g:set_o = {'info': 3}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<F3>\<F2>\<C-P>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alps', 'info': '日本語の情報'}]
set columns=40
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = -1
let g:set_o = {}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alto'}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'nope': 1}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<F3>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone
let g:items = [{'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': 'set info'}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<F3>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'also', 'info': 'one line'}, {'word': 'altar', 'info': "a\nb\nc\nd\ne"}]
split
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F3>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,preview
let g:items = [{'word': 'alpine'}, {'word': 'alpha'}, {'word': 'alps', 'info': "\tTab\nend"}]
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 'x'
let g:set_o = {'info': "two\nset lines"}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F3>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=popup
let g:items = [{'word': 'altar', 'info': "\tTab\nend"}, {'word': 'alps'}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': ''}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': ''}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F3>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alpha', 'info': "a\nb\nc\nd\ne"}]
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = 1
let g:set_o = {}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F3>\<F2>\<C-P>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup,noselect
let g:items = [{'word': 'also', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpine'}, {'word': 'alto', 'info': '日本語の情報'}, {'word': 'alps', 'info': "\tTab\nend"}, {'word': 'altar'}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'nope': 1}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F3>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alto'}]
split
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': 'set info'}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<C-N>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alto'}, {'word': 'also', 'info': "x\n"}, {'word': 'altar'}]
set lines=10
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<C-P>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto'}, {'word': 'alps', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}]
set columns=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 'x'
let g:set_o = {'nope': 1}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<F3>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,preview
let g:items = [{'word': 'alps', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': "two\nset lines"}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<C-P>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,longest,popup
let g:items = [{'word': 'alpha', 'info': 'one line'}]
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = []
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<F3>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpine'}]
vsplit
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 'x'
let g:set_o = {'info': 'set info'}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<F3>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,preview
let g:items = [{'word': 'alpha', 'info': '日本語の情報'}, {'word': 'altar', 'info': ''}, {'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alto', 'info': ''}]
set columns=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = -1
let g:set_o = {'info': "two\nset lines"}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F2>\<C-P>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpine'}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = []
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup,preview
let g:items = [{'word': 'alto', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alpine', 'info': '日本語の情報'}, {'word': 'also', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}]
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = -1
let g:set_o = {'info': "two\nset lines"}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<F3>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpine', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'also', 'info': "\tTab\nend"}]
set columns=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': 'set info'}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone
let g:items = [{'word': 'alpha', 'info': 'one line'}]
vsplit
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 1
let g:set_o = {}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alps', 'info': "\tTab\nend"}, {'word': 'alpine'}, {'word': 'alto', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'also', 'info': '日本語の情報'}]
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': 'set info'}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F3>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
normal! u
echo getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alpine', 'info': "x\n"}, {'word': 'alpha'}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = -1
let g:set_o = {'info': 'set info'}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,popup
let g:items = [{'word': 'alps', 'info': "x\n"}, {'word': 'alpha', 'info': "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14"}, {'word': 'altar', 'info': '日本語の情報'}, {'word': 'also', 'info': "\tTab\nend"}, {'word': 'alto'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 2
let g:set_o = {'nope': 1}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F3>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'also'}, {'word': 'alpha', 'info': "x\n"}]
vsplit
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': "two\nset lines"}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<C-N>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone
let g:items = [{'word': 'alps', 'info': "x\n"}, {'word': 'alpine', 'info': "\tTab\nend"}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': ''}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'altar', 'info': "a\nb\nc\nd\ne"}, {'word': 'alto'}, {'word': 'alpine'}, {'word': 'alps', 'info': "two\nlines"}, {'word': 'also', 'info': "a\nb\nc\nd\ne"}]
set columns=40
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = -1
let g:set_o = {'info': ''}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,preview
let g:items = [{'word': 'alpha', 'info': "\tTab\nend"}, {'word': 'alpine', 'info': "two\nlines"}, {'word': 'also'}]
set pumwidth=40
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = 1
let g:set_o = {}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F2>\<F3>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menu,preview
let g:items = [{'word': 'also'}, {'word': 'alps', 'info': "two\nlines"}]
set nowrap
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': 3}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F3>\<F2>\<C-P>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alpha', 'info': "two\nlines"}, {'word': 'altar'}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {'info': "two\nset lines"}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-P>\<F2>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,popup
let g:items = [{'word': 'alto', 'info': "a\nb\nc\nd\ne"}]
set nowrap
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = []
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F3>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone,noinsert,popup
let g:items = [{'word': 'alpha', 'info': 'a very long line of information that goes on and on past the width of most screens and windows here'}, {'word': 'alto', 'info': ''}, {'word': 'alps', 'info': "\tTab\nend"}, {'word': 'also', 'info': "x\n"}]
set pumwidth=40
call setline(1, ['first', 'al'])
normal! G$
let g:set_i = 0
let g:set_o = {}
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<C-N>\<F2>\<C-P>\<F2>\<F3>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone
let g:items = [{'word': 'altar', 'info': ''}, {'word': 'also', 'info': "x\n"}, {'word': 'alpha', 'info': 'one line'}, {'word': 'alpine'}, {'word': 'alps', 'info': "\tTab\nend"}]
call setline(1, ['first', repeat(' ', 50) . 'al'])
normal! G$
let g:set_i = 2
let g:set_o = []
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<F2>\<C-N>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
"---
set nonu noru nosc
function! Dump() abort
  let ci = complete_info(['selected'])
  let pw = get(ci, 'preview_winid', 0)
  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]
  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
function! Set(i, o) abort
  try
    let r = nvim__complete_set(a:i, a:o)
  catch
    call add(g:all, ['set', v:exception])
    return
  endtry
  let w = get(r, 'winid', 0)
  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])
endfunction
inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>
function! CF(findstart, base) abort
  if a:findstart
    let line = getline('.')
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~ '[a-z]'
      let start -= 1
    endwhile
    return start
  endif
  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})
endfunction
set cfu=CF
let g:all = []
let g:ev = []
for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']
  exe 'autocmd ' . e . ' * call add(g:ev, "' . e . ':" . expand("<abuf>"))'
endfor
set cot=menuone
let g:items = [{'word': 'also', 'info': ''}, {'word': 'alps', 'info': '日本語の情報'}, {'word': 'altar'}]
split
call setline(1, ['first', repeat(' ', 70) . 'al'])
normal! G$
let g:set_i = 0
let g:set_o = []
silent call feedkeys("A\<C-X>\<F2>\<C-U>\<F2>\<F3>\<F2>\<C-N>\<F2>\<F2>\<F3>\<F2>\<Esc>", 'xt')
echo g:all
echo g:ev
echo winnr('$') winnr() getline(1, '$')
echo winnr('$')
"---
set cot=menu,popup
echo nvim__complete_set(0, {'info': 'x'})
set cot=menu
try | call nvim__complete_set(0, {'info': 'x'}) | catch | echo v:exception | endtry
