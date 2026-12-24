set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list cole=1
call Line("aXXXb\tc", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list cole=1
call Line("aXXXXXXb\tc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list cole=1
call Line("aXXXXXXb\tc", "XXXXXX", "Y")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list cole=1
call Line("aXXXb\tc\tdd", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list cole=1
call Line("aaaaaaaaaaaaaXXXXXXb\tcccccccc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list cole=2
call Line("aXXXb\tc", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list cole=2
call Line("aXXXXXXb\tc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list cole=2
call Line("aXXXXXXb\tc", "XXXXXX", "Y")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list cole=2
call Line("aXXXb\tc\tdd", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list cole=2
call Line("aaaaaaaaaaaaaXXXXXXb\tcccccccc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list cole=3
call Line("aXXXb\tc", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list cole=3
call Line("aXXXXXXb\tc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list cole=3
call Line("aXXXXXXb\tc", "XXXXXX", "Y")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list cole=3
call Line("aXXXb\tc\tdd", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list cole=3
call Line("aaaaaaaaaaaaaXXXXXXb\tcccccccc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>- cole=1
call Line("aXXXb\tc", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>- cole=1
call Line("aXXXXXXb\tc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>- cole=1
call Line("aXXXXXXb\tc", "XXXXXX", "Y")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>- cole=1
call Line("aXXXb\tc\tdd", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>- cole=1
call Line("aaaaaaaaaaaaaXXXXXXb\tcccccccc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>- cole=2
call Line("aXXXb\tc", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>- cole=2
call Line("aXXXXXXb\tc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>- cole=2
call Line("aXXXXXXb\tc", "XXXXXX", "Y")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>- cole=2
call Line("aXXXb\tc\tdd", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>- cole=2
call Line("aaaaaaaaaaaaaXXXXXXb\tcccccccc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>- cole=3
call Line("aXXXb\tc", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>- cole=3
call Line("aXXXXXXb\tc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>- cole=3
call Line("aXXXXXXb\tc", "XXXXXX", "Y")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>- cole=3
call Line("aXXXb\tc\tdd", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>- cole=3
call Line("aaaaaaaaaaaaaXXXXXXb\tcccccccc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:<-> cole=1
call Line("aXXXb\tc", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:<-> cole=1
call Line("aXXXXXXb\tc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:<-> cole=1
call Line("aXXXXXXb\tc", "XXXXXX", "Y")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:<-> cole=1
call Line("aXXXb\tc\tdd", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:<-> cole=1
call Line("aaaaaaaaaaaaaXXXXXXb\tcccccccc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:<-> cole=2
call Line("aXXXb\tc", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:<-> cole=2
call Line("aXXXXXXb\tc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:<-> cole=2
call Line("aXXXXXXb\tc", "XXXXXX", "Y")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:<-> cole=2
call Line("aXXXb\tc\tdd", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:<-> cole=2
call Line("aaaaaaaaaaaaaXXXXXXb\tcccccccc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:<-> cole=3
call Line("aXXXb\tc", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:<-> cole=3
call Line("aXXXXXXb\tc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:<-> cole=3
call Line("aXXXXXXb\tc", "XXXXXX", "Y")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:<-> cole=3
call Line("aXXXb\tc\tdd", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:<-> cole=3
call Line("aaaaaaaaaaaaaXXXXXXb\tcccccccc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>-,eol:$ cole=1
call Line("aXXXb\tc", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>-,eol:$ cole=1
call Line("aXXXXXXb\tc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>-,eol:$ cole=1
call Line("aXXXXXXb\tc", "XXXXXX", "Y")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>-,eol:$ cole=1
call Line("aXXXb\tc\tdd", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>-,eol:$ cole=1
call Line("aaaaaaaaaaaaaXXXXXXb\tcccccccc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>-,eol:$ cole=2
call Line("aXXXb\tc", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>-,eol:$ cole=2
call Line("aXXXXXXb\tc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>-,eol:$ cole=2
call Line("aXXXXXXb\tc", "XXXXXX", "Y")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>-,eol:$ cole=2
call Line("aXXXb\tc\tdd", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>-,eol:$ cole=2
call Line("aaaaaaaaaaaaaXXXXXXb\tcccccccc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>-,eol:$ cole=3
call Line("aXXXb\tc", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>-,eol:$ cole=3
call Line("aXXXXXXb\tc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>-,eol:$ cole=3
call Line("aXXXXXXb\tc", "XXXXXX", "Y")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>-,eol:$ cole=3
call Line("aXXXb\tc\tdd", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list listchars=tab:>-,eol:$ cole=3
call Line("aaaaaaaaaaaaaXXXXXXb\tcccccccc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list showbreak=> cole=1
call Line("aXXXb\tc", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list showbreak=> cole=1
call Line("aXXXXXXb\tc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list showbreak=> cole=1
call Line("aXXXXXXb\tc", "XXXXXX", "Y")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list showbreak=> cole=1
call Line("aXXXb\tc\tdd", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list showbreak=> cole=1
call Line("aaaaaaaaaaaaaXXXXXXb\tcccccccc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list showbreak=> cole=2
call Line("aXXXb\tc", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list showbreak=> cole=2
call Line("aXXXXXXb\tc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list showbreak=> cole=2
call Line("aXXXXXXb\tc", "XXXXXX", "Y")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list showbreak=> cole=2
call Line("aXXXb\tc\tdd", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list showbreak=> cole=2
call Line("aaaaaaaaaaaaaXXXXXXb\tcccccccc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list showbreak=> cole=3
call Line("aXXXb\tc", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list showbreak=> cole=3
call Line("aXXXXXXb\tc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list showbreak=> cole=3
call Line("aXXXXXXb\tc", "XXXXXX", "Y")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list showbreak=> cole=3
call Line("aXXXb\tc\tdd", "XXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak list showbreak=> cole=3
call Line("aaaaaaaaaaaaaXXXXXXb\tcccccccc", "XXXXXX", "")
call add(g:r, [sort(items(screenpos(0, 1, len(getline(1))))), sort(items(winsaveview()))])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak
call Line('aaaHIDDENbbb', 'HIDDEN', '')
call nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_lines': [[['footer']]], 'virt_lines_above': v:false})
call add(g:r, [screenpos(0, 1, len(getline(1))).row, screenpos(0, 1, 1).row])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set linebreak
call Line('aaaHIDDENbbb', 'HIDDEN', '')
call nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_lines': [[['footer']]], 'virt_lines_above': v:true})
call add(g:r, [screenpos(0, 1, len(getline(1))).row, screenpos(0, 1, 1).row])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set nolinebreak
call Line('aaaHIDDENbbb', 'HIDDEN', '')
call nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_lines': [[['footer']]], 'virt_lines_above': v:false})
call add(g:r, [screenpos(0, 1, len(getline(1))).row, screenpos(0, 1, 1).row])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set nolinebreak
call Line('aaaHIDDENbbb', 'HIDDEN', '')
call nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_lines': [[['footer']]], 'virt_lines_above': v:true})
call add(g:r, [screenpos(0, 1, len(getline(1))).row, screenpos(0, 1, 1).row])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set virtualedit=all
call Line('aaaaaaaaaaHIDDENbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb', 'HIDDEN', '')
call setpos('.', [0, 1, 46, 5]) | exe 'normal g0' | call add(g:r, [col('.') - 1 - 46, getcurpos()[4]])
call setpos('.', [0, 1, 46, 5]) | exe 'normal gm' | call add(g:r, [col('.') - 1 - 46, getcurpos()[4]])
call setpos('.', [0, 1, 46, 5]) | exe 'normal g$' | call add(g:r, [col('.') - 1 - 46, getcurpos()[4]])
call setpos('.', [0, 1, 46, 5]) | exe 'normal gM' | call add(g:r, [col('.') - 1 - 46, getcurpos()[4]])
call setpos('.', [0, 1, 46, 5]) | exe 'normal g^' | call add(g:r, [col('.') - 1 - 46, getcurpos()[4]])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set virtualedit=all
call setline(1, 'aaaaaaaaaabbbbbbbbbbbbbbbbbbbbbbbbbbbbbb')
call setpos('.', [0, 1, 40, 5]) | exe 'normal g0' | call add(g:r, [col('.') - 1 - 40, getcurpos()[4]])
call setpos('.', [0, 1, 40, 5]) | exe 'normal gm' | call add(g:r, [col('.') - 1 - 40, getcurpos()[4]])
call setpos('.', [0, 1, 40, 5]) | exe 'normal g$' | call add(g:r, [col('.') - 1 - 40, getcurpos()[4]])
call setpos('.', [0, 1, 40, 5]) | exe 'normal gM' | call add(g:r, [col('.') - 1 - 40, getcurpos()[4]])
call setpos('.', [0, 1, 40, 5]) | exe 'normal g^' | call add(g:r, [col('.') - 1 - 40, getcurpos()[4]])
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set showbreak= nobreakindent nolist nonumber cpoptions& virtualedit=
call Line("aaaaaaaaaaaaaaaaaaaa HIDDEN cccccccccccccccccc", 'HIDDEN', '')
call add(g:r, screenpos(0, 1, len(getline(1))).row)
call add(g:r, After(35, 'g0'))
call add(g:r, After(35, 'g^'))
call add(g:r, After(35, 'gm'))
call add(g:r, After(35, 'g$'))
call add(g:r, After(35, 'gM'))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set showbreak= nobreakindent nolist nonumber cpoptions& virtualedit= showbreak=>>
call Line("aaaaaaaaaaHIDDENbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb", 'HIDDEN', '')
call add(g:r, screenpos(0, 1, len(getline(1))).row)
call add(g:r, After(0, 'gj'))
call add(g:r, After(0, 'gjgj'))
call add(g:r, After(30, 'g0'))
call add(g:r, After(30, 'g$'))
call add(g:r, After(30, 'g$g$'))
call add(g:r, After(30, 'gm'))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set showbreak= nobreakindent nolist nonumber cpoptions& virtualedit= breakindent breakindentopt=min:0
call Line("    aaaaaaHIDDENbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb", 'HIDDEN', '')
call add(g:r, screenpos(0, 1, len(getline(1))).row)
call add(g:r, After(0, 'gj'))
call add(g:r, After(0, 'gjgj'))
call add(g:r, After(30, 'g0'))
call add(g:r, After(30, 'g$'))
call add(g:r, After(30, 'g$g$'))
call add(g:r, After(30, 'gm'))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set showbreak= nobreakindent nolist nonumber cpoptions& virtualedit=
call Line("aaaaaaaaaaHIDDEN古古古古古古古古古古古古古古古", 'HIDDEN', '')
call add(g:r, screenpos(0, 1, len(getline(1))).row)
call add(g:r, After(0, 'gj'))
call add(g:r, After(40, 'g0'))
call add(g:r, After(40, 'g$'))
call add(g:r, After(40, 'gm'))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set showbreak= nobreakindent nolist nonumber cpoptions& virtualedit=
call Line("aaaaaaaaaaHIDDENéééééééééééééééééééééééééééééé", 'HIDDEN', '')
call add(g:r, screenpos(0, 1, len(getline(1))).row)
call add(g:r, After(0, 'gj'))
call add(g:r, After(45, 'g0'))
call add(g:r, After(45, 'g$'))
call add(g:r, After(45, 'gm'))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set showbreak= nobreakindent nolist nonumber cpoptions& virtualedit=
call Line("aaaaaHIDDEN\tbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb", 'HIDDEN', '')
call add(g:r, screenpos(0, 1, len(getline(1))).row)
call add(g:r, After(0, 'gj'))
call add(g:r, After(30, 'g0'))
call add(g:r, After(30, 'g$'))
call add(g:r, After(30, 'gm'))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set showbreak= nobreakindent nolist nonumber cpoptions& virtualedit= list listchars=eol:$
call Line("aaaaaHIDDEN\tbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb", 'HIDDEN', '')
call add(g:r, screenpos(0, 1, len(getline(1))).row)
call add(g:r, After(0, 'gj'))
call add(g:r, After(20, 'g0'))
call add(g:r, After(20, 'g$'))
call add(g:r, After(20, 'gm'))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set showbreak= nobreakindent nolist nonumber cpoptions& virtualedit= number numberwidth=4 cpoptions+=n
call Line("aaaaaaaaaaHIDDENbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb", 'HIDDEN', '')
call add(g:r, screenpos(0, 1, len(getline(1))).row)
call add(g:r, After(30, 'g0'))
call add(g:r, After(30, 'g$'))
call add(g:r, After(0, 'gj'))
call add(g:r, After(30, 'gm'))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set showbreak= nobreakindent nolist nonumber cpoptions& virtualedit= breakindent breakindentopt=min:0
call Line("aaaaaaHIDDENbbbbbbbbbbbb\tccccc", 'HIDDEN', '')
call add(g:r, screenpos(0, 1, len(getline(1))).row)
call add(g:r, After(0, 'g$'))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set showbreak= nobreakindent nolist nonumber cpoptions& virtualedit=
call Line("  HIDDEN  A", 'HIDDEN', '')
call add(g:r, screenpos(0, 1, len(getline(1))).row)
call add(g:r, After(0, 'g^'))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set showbreak= nobreakindent nolist nonumber cpoptions& virtualedit=
call Line("  HIDDEN  ", 'HIDDEN', '')
call add(g:r, screenpos(0, 1, len(getline(1))).row)
call add(g:r, After(0, 'g^'))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set showbreak= nobreakindent nolist nonumber cpoptions& virtualedit= virtualedit=all
call Line("  HIDDEN  ", 'HIDDEN', '')
call add(g:r, screenpos(0, 1, len(getline(1))).row)
call add(g:r, After(0, 'g^'))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
call Line('aaaaaaaaaaHIDDENbbbbb', 'HIDDEN', '')
call nvim_buf_set_extmark(0, g:ns, 0, 20, {'virt_text': [['XXXXXXXXXX']], 'virt_text_pos': 'inline'})
call add(g:r, screenpos(0, 1, len(getline(1))).row)
call add(g:r, After(0, 'gj'))
call add(g:r, After(0, 'g$'))
call add(g:r, After(0, 'gm'))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
call Line('aaaaaaaaaaaaaaHIDDENbbbb', 'HIDDEN', '')
call nvim_buf_set_extmark(0, g:ns, 0, 14, {'virt_text': [['XXX']], 'virt_text_pos': 'inline'})
call add(g:r, screenpos(0, 1, len(getline(1))).row)
call add(g:r, After(0, 'gj'))
call add(g:r, After(0, 'g$'))
call add(g:r, After(0, 'gm'))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set nowrap
call Line('aaaaaaaaaaaaaaaaaaaa  cccccccccccccccccccccccccccccc', 'aaaaaaaaaaaaaaaaaaaa', '')
call winrestview({'lnum': 1, 'col': 35, 'leftcol': 20})
call add(g:r, sort(items(screenpos(0, 1, 21))))
call winrestview({'lnum': 1, 'col': 35, 'leftcol': 20}) | call add(g:r, After(35, 'g0'))
call winrestview({'lnum': 1, 'col': 35, 'leftcol': 20}) | call add(g:r, After(35, 'g^'))
call winrestview({'lnum': 1, 'col': 35, 'leftcol': 20}) | call add(g:r, After(35, 'gm'))
call winrestview({'lnum': 1, 'col': 35, 'leftcol': 20}) | call add(g:r, After(35, 'g$'))
call winrestview({'lnum': 1, 'col': 35, 'leftcol': 20}) | call add(g:r, After(35, 'gM'))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
call nvim_open_win(0, v:true, {'relative': 'editor', 'row': 0, 'col': 0, 'width': 8, 'height': 3, 'style': 'minimal'})
set smoothscroll showbreak=> tabstop=64 virtualedit=all
call Line("XXXXXXXXXXXXXXXXXXXX\tabcdefghijk", 'XXXXXXXXXXXXXXXXXXXX', '')
call winrestview({'lnum': 1, 'col': 20, 'coladd': 25, 'topline': 1, 'skipcol': 24})
call add(g:r, sort(items(winsaveview())))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
call nvim_open_win(0, v:true, {'relative': 'editor', 'row': 0, 'col': 0, 'width': 8, 'height': 3, 'style': 'minimal'})
set smoothscroll showbreak=> tabstop=64 virtualedit=all
call Line("XXXXXXXXXXXXXXXXXXXX\tabcdefghijk", 'XXXXXXXXXXXXXXXXXXXX', '')
call winrestview({'lnum': 1, 'col': 21, 'topline': 1, 'skipcol': 56})
call add(g:r, sort(items(winsaveview())))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
call nvim_open_win(0, v:true, {'relative': 'editor', 'row': 0, 'col': 0, 'width': 8, 'height': 3, 'style': 'minimal'})
set smoothscroll showbreak=> tabstop=64 virtualedit=all
call Line("XXXXXXXXXXXXXXXXXXXX\tabcdefghijk", 'XXXXXXXXXXXXXXXXXXXX', '')
call winrestview({'lnum': 1, 'col': 21, 'topline': 1, 'skipcol': 8})
call add(g:r, sort(items(winsaveview())))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
call nvim_open_win(0, v:true, {'relative': 'editor', 'row': 0, 'col': 0, 'width': 8, 'height': 3, 'style': 'minimal'})
set smoothscroll showbreak= tabstop=64 virtualedit=all
call Line("XXXXXXXXXXXXXXXXXXXX\tabcdefghijk", 'XXXXXXXXXXXXXXXXXXXX', '')
call winrestview({'lnum': 1, 'col': 20, 'coladd': 25, 'topline': 1, 'skipcol': 24})
call add(g:r, sort(items(winsaveview())))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
call nvim_open_win(0, v:true, {'relative': 'editor', 'row': 0, 'col': 0, 'width': 8, 'height': 3, 'style': 'minimal'})
set smoothscroll showbreak= tabstop=64 virtualedit=all
call Line("XXXXXXXXXXXXXXXXXXXX\tabcdefghijk", 'XXXXXXXXXXXXXXXXXXXX', '')
call winrestview({'lnum': 1, 'col': 21, 'topline': 1, 'skipcol': 56})
call add(g:r, sort(items(winsaveview())))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
call nvim_open_win(0, v:true, {'relative': 'editor', 'row': 0, 'col': 0, 'width': 8, 'height': 3, 'style': 'minimal'})
set smoothscroll showbreak= tabstop=64 virtualedit=all
call Line("XXXXXXXXXXXXXXXXXXXX\tabcdefghijk", 'XXXXXXXXXXXXXXXXXXXX', '')
call winrestview({'lnum': 1, 'col': 21, 'topline': 1, 'skipcol': 8})
call add(g:r, sort(items(winsaveview())))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
call nvim_open_win(0, v:true, {'relative': 'editor', 'row': 0, 'col': 0, 'width': 8, 'height': 3, 'style': 'minimal'})
set smoothscroll showbreak=> list listchars=tab:>- tabstop=64 virtualedit=all
call Line("XXXXXXXXXXXXXXXXXXXX\tabcdefghijk", 'XXXXXXXXXXXXXXXXXXXX', '')
call winrestview({'lnum': 1, 'col': 20, 'coladd': 25, 'topline': 1, 'skipcol': 24})
call add(g:r, sort(items(winsaveview())))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
call nvim_open_win(0, v:true, {'relative': 'editor', 'row': 0, 'col': 0, 'width': 8, 'height': 3, 'style': 'minimal'})
set smoothscroll showbreak=> list listchars=tab:>- tabstop=64 virtualedit=all
call Line("XXXXXXXXXXXXXXXXXXXX\tabcdefghijk", 'XXXXXXXXXXXXXXXXXXXX', '')
call winrestview({'lnum': 1, 'col': 21, 'topline': 1, 'skipcol': 56})
call add(g:r, sort(items(winsaveview())))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
call nvim_open_win(0, v:true, {'relative': 'editor', 'row': 0, 'col': 0, 'width': 8, 'height': 3, 'style': 'minimal'})
set smoothscroll showbreak=> list listchars=tab:>- tabstop=64 virtualedit=all
call Line("XXXXXXXXXXXXXXXXXXXX\tabcdefghijk", 'XXXXXXXXXXXXXXXXXXXX', '')
call winrestview({'lnum': 1, 'col': 21, 'topline': 1, 'skipcol': 8})
call add(g:r, sort(items(winsaveview())))
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set smoothscroll
call Line('aaaaaaaaaaHIDDENbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbaaaaaaaaaaHIDDENbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb', 'HIDDEN', '')
exe "normal! \<C-E>"
call add(g:r, sort(items(winsaveview())))
let g:w1 = Win()
exe "normal! \<C-E>"
call add(g:r, sort(items(winsaveview())))
echo g:w1
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set smoothscroll showbreak=>
call Line('aaaaaaaaaaHIDDENbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbaaaaaaaaaaHIDDENbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb', 'HIDDEN', '')
exe "normal! \<C-E>"
call add(g:r, sort(items(winsaveview())))
let g:w1 = Win()
exe "normal! \<C-E>"
call add(g:r, sort(items(winsaveview())))
echo g:w1
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
function! Win() abort
  echo ''
  redraw
  let [r0, c0] = win_screenpos(0)
  let seen = {}
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let out = []
  for r in range(r0, r0 + winheight(0) - 1)
    let t = '' | let a = ''
    for k in range(c0, c0 + winwidth(0) - 1)
      let t .= screenstring(r, k)
      let a .= Att(screenattr(r, k))
    endfor
    call add(out, t . '|' . a)
  endfor
  return out
endfunction
function! Line(text, hidden, repl) abort
  call nvim_buf_clear_namespace(0, g:ns, 0, -1)
  call setline(1, a:text)
  let c = stridx(a:text, a:hidden)
  call nvim_buf_set_extmark(0, g:ns, 0, c, {'end_col': c + len(a:hidden), 'conceal': a:repl})
endfunction
function! After(col, keys) abort
  call cursor(1, a:col + 1)
  exe "normal " . a:keys
  return [col('.') - 1, getcurpos()[4]]
endfunction
let g:ns = nvim_create_namespace('t')
let g:r = []
set smoothscroll number
call Line('aaaaaaaaaaHIDDENbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbaaaaaaaaaaHIDDENbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb', 'HIDDEN', '')
exe "normal! \<C-E>"
call add(g:r, sort(items(winsaveview())))
let g:w1 = Win()
exe "normal! \<C-E>"
call add(g:r, sort(items(winsaveview())))
echo g:w1
echo g:r
echo Win()
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, [repeat('a', 50), 'b', repeat('c', 25)])
echo H({})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, [repeat('a', 50), 'b', repeat('c', 25)])
echo H({'start_row': 0, 'end_row': 1})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, [repeat('a', 50), 'b', repeat('c', 25)])
echo H({'start_row': 0, 'start_vcol': 25})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, [repeat('a', 50), 'b', repeat('c', 25)])
echo H({'start_row': 0, 'start_vcol': 19}) H({'start_row': 0, 'start_vcol': 20}) H({'start_row': 0, 'start_vcol': 50})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, [repeat('a', 50), 'b', repeat('c', 25)])
echo H({'end_row': 0, 'end_vcol': 21}) H({'end_row': 0, 'end_vcol': 20}) H({'end_row': 0, 'end_vcol': 0})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, [repeat('a', 50), 'b', repeat('c', 25)])
echo H({'max_height': 2}) H({'max_height': 1}) H({'max_height': 4})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, [repeat('a', 50), 'b', repeat('c', 25)])
echo H({'end_row': 2, 'end_vcol': 20, 'max_height': 3})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, [repeat('a', 50), 'b', repeat('c', 25)])
echo H({'start_row': 0, 'end_row': 0, 'max_height': 2}) H({'start_row': 0, 'start_vcol': 5, 'end_row': 0, 'end_vcol': 45})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, [repeat('a', 50), 'b', repeat('c', 25)])
echo H({'start_row': -2, 'end_row': -1}) H({'start_row': -3})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, [repeat('a', 50), 'b', repeat('c', 25)])
echo H({'start_row': 5}) H({'end_row': -9})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, [repeat('a', 50), 'b', repeat('c', 25)])
echo H({'start_row': 2, 'end_row': 1})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, [repeat('a', 50), 'b', repeat('c', 25)])
echo H({'start_vcol': 1}) H({'end_vcol': 1})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, [repeat('a', 50), 'b', repeat('c', 25)])
echo H({'start_row': 0, 'start_vcol': -1}) H({'end_row': 0, 'end_vcol': -1})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, [repeat('a', 50), 'b', repeat('c', 25)])
echo H({'max_height': 0}) H({'max_height': -3})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, [repeat('a', 50), 'b', repeat('c', 25)])
echo H({'start_row': 0, 'end_row': 0, 'start_vcol': 9, 'end_vcol': 3}) H({'start_row': 0, 'end_row': 1, 'start_vcol': 9, 'end_vcol': 3})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, [repeat('a', 50), 'b', repeat('c', 25)])
echo H({'foo': 1}) H({'start_row': 'x'}) H({'max_height': 1.5})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, [repeat('a', 50), 'b', repeat('c', 25)])
try | call nvim_win_text_height(9999, {}) | catch | echo v:exception | endtry
try | call nvim_win_text_height('x', {}) | catch | echo v:exception | endtry
try | call nvim_win_text_height(0, 1) | catch | echo v:exception | endtry
echo H([])
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, repeat('a', 10) . repeat('H', 20) . repeat('b', 20))
call nvim_buf_set_extmark(0, g:ns, 0, 10, {'end_col': 30, 'conceal': ''})
echo H({}) H({'end_row': 0, 'end_vcol': 35}) H({'end_row': 0, 'end_vcol': 25})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, repeat('a', 10) . repeat('H', 20) . repeat('b', 20))
call nvim_buf_set_extmark(0, g:ns, 0, 10, {'end_col': 30, 'conceal': ''})
echo H({'max_height': 1}) H({'start_row': 0, 'start_vcol': 40}) H({'start_row': 0, 'start_vcol': 15})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, repeat('a', 10) . repeat('H', 20) . repeat('b', 30))
call nvim_buf_set_extmark(0, g:ns, 0, 10, {'end_col': 30, 'conceal': 'x'})
echo H({}) H({'max_height': 1}) H({'max_height': 2})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, ['one', repeat('x', 30), 'three', 'four', 'five'])
2,4fold
echo H({}) H({'start_row': 1, 'start_vcol': 3}) H({'end_row': 2, 'end_vcol': 2})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, ['one', repeat('x', 30), 'three', 'four', 'five'])
2,4fold
echo H({'start_row': 2}) H({'end_row': 3}) H({'max_height': 2})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, ['one', 'two', 'three'])
call nvim_buf_set_extmark(0, g:ns, 1, 0, {'virt_lines': [[['v1']], [['v2']]], 'virt_lines_above': v:true})
call nvim_buf_set_extmark(0, g:ns, 2, 0, {'virt_lines': [[['v3']]]})
echo H({}) H({'end_row': 2}) H({'start_row': 1, 'end_row': 1}) H({'max_height': 2})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
set list listchars=eol:$
call setline(1, [repeat('a', 20), 'b'])
echo H({}) H({'end_row': 0, 'end_vcol': 100}) H({'max_height': 1})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
set nu
call setline(1, [repeat('a', 50), 'b'])
echo H({}) H({'start_row': 0, 'start_vcol': 16}) H({'end_row': 0, 'end_vcol': 17})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
set nu cpo+=n
call setline(1, [repeat('a', 50), 'b'])
echo H({}) H({'start_row': 0, 'start_vcol': 40}) H({'end_row': 0, 'end_vcol': 40})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
set nowrap
call setline(1, [repeat('a', 50), 'b'])
echo H({}) H({'start_row': 0, 'start_vcol': 40}) H({'end_row': 0, 'end_vcol': 40})
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, ['a', 'b', 'c'])
let w = win_getid()
wincmd l
call setline(1, repeat('z', 100))
echo sort(items(nvim_win_text_height(w, {}))) sort(items(nvim_win_text_height(0, {})))
"---
set nonu noru nosc
set wrap cole=2 cocu=nvic
vsplit
vertical resize 20
let g:ns = nvim_create_namespace('t')
function! H(o) abort
  try
    return sort(items(nvim_win_text_height(0, a:o)))
  catch
    return v:exception
  endtry
endfunction
call setline(1, ['a', 'bb', 'ccc'])
call nvim_buf_set_extmark(0, g:ns, 1, 0, {'conceal_lines': ''})
echo H({}) H({'start_row': 1, 'end_row': 1})
