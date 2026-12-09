set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                    x'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-N>\<PageDown>\<F2>\<BS>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                              '])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<F2>\<C-N>\<F2>\<C-N>\<PageDown>\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                              al'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-L>\<F2>x\<F2>p\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                    a'])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['a'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>p\<F2>\<C-P>\<C-P>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '     '])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<Down>\<F2>\<C-N>\<F2>\<C-E>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<PageDown>\<F2>\<Up>\<F2>\<C-N>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                              a'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 2
silent call feedkeys("A\<F5>\<F2>al\<F2>\<C-N>a\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', 'a'])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>p\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                        x'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 1
silent call feedkeys("A\<F5>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'x'])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 1
silent call feedkeys("A\<F5>\<F2>al\<F2>\<PageDown>\<F2>al\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                                          a'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                      a'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-Y>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                            al'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', ''])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F3>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                        al'])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>p\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<PageUp>\<F2>\<Up>\<Up>\<Up>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'x'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                                      x'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<BS>\<F2>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        al'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                    '])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          x'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '     al'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', ''])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', ''])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>x\<F2>\<C-P>\<F2>\<Down>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                            al'])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 1
silent call feedkeys("A\<F5>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                            al'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<Down>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<Up>\<F2>\<Up>\<Up>\<Up>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        al'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<PageUp>\<F2>\<C-Y>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        a'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['     '])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<PageDown>\<PageDown>\<F2>p\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                    al'])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<Down>\<F2>\<PageUp>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                        al'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<PageUp>\<F2>\<C-P>\<C-P>\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-L>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                    a'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                              al'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>x\<F2>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                        '])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<Down>\<F2>\<C-N>\<F2>l\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['     a'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<PageUp>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        x'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<C-N>\<C-N>\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                          '])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                          '])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 2
silent call feedkeys("A\<F5>\<F2>p\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'x'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                            '])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<PageUp>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                            al'])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<PageDown>\<F2>\<C-Y>\<F2>\<PageDown>\<PageUp>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                              a'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        al'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-E>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '     '])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>x\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                    x'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>a\<F2>\<C-N>\<PageDown>\<F2>p\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                            '])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                    a'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                            '])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-Y>\<F2>\<PageDown>\<F2>al\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['     a'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<BS>\<F2>\<C-N>\<PageDown>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                    x'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Down>\<F2>x\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                              al'])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<F2>a\<F2>\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-E>\<F2>\<C-P>\<C-P>\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>p\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                            a'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', ''])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<BS>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          x'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-E>\<F2>\<C-N>\<PageDown>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                                      al'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<F2>\<C-N>a\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, [''])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<PageDown>\<F2>\<C-P>\<C-P>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        a'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-P>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                      al'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                          x'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, [''])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                    x'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<Up>\<F2>\<C-N>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                          x'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>p\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-P>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                                          x'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-P>\<F2>\<C-P>\<C-P>\<F2>\<C-N>a\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                    x'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                    a'])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                              a'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-E>\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        a'])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-L>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'x'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                    a'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-L>\<F2>\<PageDown>\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        x'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<C-E>\<F2>\<C-E>\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                              '])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                          x'])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                        '])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['a'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>x\<F2>\<PageDown>\<F2>\<C-N>a\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['     x'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          al'])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<C-P>\<F2>\<Up>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                          a'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 2
silent call feedkeys("A\<F5>\<F2>al\<F2>a\<F2>\<Down>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '     '])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>a\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['     '])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>x\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                    a'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 2
silent call feedkeys("A\<F3>\<F2>a\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                            '])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<PageUp>\<F2>\<BS>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                          a'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '     a'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                    al'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                        al'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<C-P>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', 'a'])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<Down>\<F2>\<C-N>\<C-L>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                      a'])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        '])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 0
silent call feedkeys("A\<F3>\<F2>al\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                            '])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-P>\<F2>\<C-P>\<C-P>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        '])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 2
silent call feedkeys("A\<F5>\<F2>x\<F2>\<PageUp>\<F2>\<PageDown>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, [''])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>l\<F2>\<Up>\<Up>\<Up>\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                                      al'])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-N>\<F2>\<BS>\<F2>\<C-E>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                              a'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                                          '])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>p\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                              al'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['a'])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['     a'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<PageUp>\<F2>\<C-P>\<C-P>\<F2>\<BS>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-N>\<BS>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                            '])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 2
silent call feedkeys("A\<F5>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                              x'])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                            al'])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<BS>\<F2>\<PageDown>\<PageDown>\<F2>p\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                      a'])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<C-P>\<C-P>\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                          '])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<BS>\<F2>\<C-N>\<PageDown>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '     x'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-P>\<F2>\<C-N>\<BS>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                              al'])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>a\<F2>\<PageDown>\<PageDown>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                      x'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-P>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                        x'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 1
silent call feedkeys("A\<F5>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                    x'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 0
silent call feedkeys("A\<F3>\<F2>al\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                    al'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<BS>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                      '])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          '])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>x\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['a'])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                    '])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                      '])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>x\<F2>p\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                      al'])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<Up>\<Up>\<Up>\<F2>\<Up>\<F2>a\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                    x'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<Down>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '     al'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 2
silent call feedkeys("A\<F3>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                    al'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          x'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<C-P>\<C-P>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<BS>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                              x'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<PageDown>\<F2>\<C-Y>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                      x'])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                              al'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        al'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-P>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<BS>\<F2>\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                    x'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>\<BS>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>p\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                      x'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<F2>\<PageUp>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          al'])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<PageUp>\<F2>\<Up>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                              a'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>\<C-L>\<F2>\<C-N>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                                          x'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<Up>\<F2>\<C-N>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                                              '])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>x\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          '])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>al\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                      x'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-L>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '     x'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-E>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                            '])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                              x'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>a\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['x'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<BS>\<F2>p\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                      '])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<PageDown>\<F2>\<PageDown>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                            x'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<F2>al\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          x'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<F2>\<Down>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                            '])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 1
silent call feedkeys("A\<F5>\<F2>l\<F2>\<C-N>\<BS>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                              x'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>x\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                    x'])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                    a'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<PageDown>\<PageUp>\<F2>\<C-P>\<C-P>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                      '])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                            a'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<Up>\<Up>\<Up>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                              a'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                    '])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                    x'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<Down>\<F2>\<PageDown>\<PageDown>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                            '])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                        x'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>x\<F2>\<C-N>\<C-L>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                        x'])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                          a'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                    x'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<F2>\<C-N>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                        al'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>a\<F2>\<Up>\<F2>\<Up>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                      '])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-L>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['x'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                              a'])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<PageDown>\<PageDown>\<F2>\<C-P>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        '])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-E>\<F2>\<C-N>\<C-L>\<F2>\<PageUp>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                          x'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<PageUp>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                              a'])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<PageDown>\<PageDown>\<F2>\<BS>\<F2>\<Down>\<F2>p\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['x'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 2
silent call feedkeys("A\<F3>\<F2>p\<F2>\<C-E>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                              a'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                    al'])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>x\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                        '])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<PageUp>\<F2>\<Down>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                            a'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>l\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 1
silent call feedkeys("A\<F5>\<F2>a\<F2>\<PageDown>\<PageDown>\<F2>\<PageDown>\<PageUp>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['     al'])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<F2>x\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['a'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>p\<F2>\<C-Y>\<F2>\<PageDown>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                          al'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>a\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                              x'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                      a'])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>l\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                              a'])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<PageUp>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                            '])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                        x'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<F2>\<C-N>\<BS>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', ''])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<BS>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                              x'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<C-Y>\<F2>\<C-N>\<C-N>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                    x'])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<Up>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                    x'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>x\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['a'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F3>\<F2>l\<F2>x\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '     a'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<C-P>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          '])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 2
silent call feedkeys("A\<F5>\<F2>al\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['x'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<PageDown>\<PageDown>\<F2>al\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          a'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '     x'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-P>\<C-P>\<F2>\<C-N>\<C-L>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        a'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                    x'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 1
silent call feedkeys("A\<F5>\<F2>x\<F2>p\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                            x'])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<F2>x\<F2>a\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                    x'])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-L>\<F2>p\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                      '])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '     x'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', 'x'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                    al'])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<F2>\<C-N>\<BS>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                            '])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Up>\<F2>\<PageDown>\<PageDown>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', ''])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<PageDown>\<F2>\<C-P>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['     a'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', ''])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<C-N>\<C-L>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                                      x'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>x\<F2>\<C-N>\<C-L>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '     x'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                    x'])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                          '])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                              x'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-P>\<F2>\<C-N>\<F2>l\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                      x'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 2
silent call feedkeys("A\<F3>\<F2>p\<F2>\<C-N>\<PageDown>\<F2>al\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                                      al'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<PageUp>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                          al'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<PageDown>\<F2>al\<F2>\<Down>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                          '])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 2
silent call feedkeys("A\<F3>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                            al'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                      al'])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                              '])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<BS>\<F2>a\<F2>\<Up>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 2
silent call feedkeys("A\<F5>\<F2>al\<F2>p\<F2>\<C-P>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 2
silent call feedkeys("A\<F5>\<F2>a\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '     '])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                      x'])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                            x'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '     a'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<F2>\<PageDown>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                          a'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 1
silent call feedkeys("A\<F5>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                            a'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-L>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                      '])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-Y>\<F2>\<C-N>a\<F2>al\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                              a'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-P>\<C-P>\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['al'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<PageUp>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                        x'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<BS>\<F2>\<PageUp>\<F2>a\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                      '])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<PageDown>\<PageUp>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                            al'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<BS>\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                            al'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                        '])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<BS>\<F2>\<C-N>\<C-L>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                    a'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 2
silent call feedkeys("A\<F5>\<F2>a\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '     x'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-Y>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>l\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                      a'])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-P>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                            '])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<F2>\<C-N>\<C-N>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                              x'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>a\<F2>\<Up>\<Up>\<Up>\<F2>\<C-N>a\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                        '])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<F2>\<C-N>\<C-L>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                        al'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                              '])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                            x'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                        a'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                              al'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>p\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                      al'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, [''])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 2
silent call feedkeys("A\<F5>\<F2>x\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                    a'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-P>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '     '])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'x'])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<C-N>\<F2>l\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                          '])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<BS>\<F2>\<C-E>\<F2>\<C-N>\<C-N>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, [''])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<Up>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                          '])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                                      x'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F3>\<F2>l\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<C-N>\<PageDown>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', ''])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<PageUp>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                                      al'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        '])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<PageDown>\<PageDown>\<F2>x\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          a'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<PageDown>\<PageUp>\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '     al'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', 'al'])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                          '])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<PageDown>\<F2>al\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                                          x'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                        a'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-P>\<C-P>\<F2>\<C-E>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                    a'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                              al'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>al\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        x'])
normal! G
let g:items = [{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<C-N>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                              al'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-L>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                          al'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<PageUp>\<F2>\<Up>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                            a'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                    '])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-L>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                            a'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '     x'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                        al'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<C-N>a\<F2>al\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                          a'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<C-N>\<BS>\<F2>p\<F2>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                                      al'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<C-N>\<PageDown>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                          a'])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>a\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                      al'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<C-N>\<C-L>\<F2>\<Down>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                            a'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-E>\<F2>\<C-N>\<BS>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                            a'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 2
silent call feedkeys("A\<F3>\<F2>p\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', 'x'])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                            '])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-Y>\<F2>\<C-N>\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                    al'])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>l\<F2>\<Up>\<Up>\<Up>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                              '])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<PageDown>\<F2>\<C-N>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                            x'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-E>\<F2>al\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', 'x'])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-N>\<PageDown>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                            x'])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>al\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<C-N>\<C-L>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                              x'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<Down>\<F2>\<C-N>\<PageDown>\<F2>\<Down>\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          x'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '     '])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-P>\<C-P>\<F2>\<Up>\<Up>\<Up>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                                          x'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-P>\<C-P>\<F2>\<PageDown>\<PageUp>\<F2>x\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['     '])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-N>\<PageDown>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-Y>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                    x'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                                              '])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '     x'])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 2
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>l\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        al'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<C-N>\<PageDown>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', 'al'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-L>\<F2>\<C-N>\<C-N>\<F2>\<C-P>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                                                                      '])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '                    al'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['     x'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 2
silent call feedkeys("A\<F3>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['     a'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>al\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                      al'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<Up>\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                      a'])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<C-N>\<F2>\<Up>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['a'])
normal! G
let g:items = [{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<BS>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                    a'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<PageDown>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['x'])
normal! G
let g:items = map(range(12), '{"word": "w" . v:val, "kind": "k" . repeat("x", v:val % 4), "menu": repeat("m", v:val % 5)}')
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-P>\<C-P>\<F2>\<C-Y>\<F2>\<PageDown>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                      al'])
normal! G
let g:items = map(range(30), '"item" . v:val')
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', ''])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 2
silent call feedkeys("A\<F5>\<F2>al\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                        x'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>a\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', 'x'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<Up>\<F2>\<C-E>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                      al'])
normal! G
let g:items = ['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<BS>\<F2>\<C-N>a\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          al'])
normal! G
let g:items = [{'word': 'one', 'menu': 'only menu'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<BS>\<F2>a\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                      a'])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 1
silent call feedkeys("A\<F3>\<F2>\<BS>\<F2>\<C-P>\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                              x'])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                      x'])
normal! G
let g:items = [{'word': "tab\tword", 'menu': "a\tb"}, 'x']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>p\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                                          '])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = [{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]
let g:off = 0
silent call feedkeys("A\<F5>\<F2>p\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '                                                            '])
normal! G
let g:items = [{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>al\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['                                                                          x'])
normal! G
let g:items = ['xa', 'xb', 'ya', 'yb', 'xc']
let g:off = 0
silent call feedkeys("A\<F3>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['x'])
normal! G
let g:items = ['al', 'alp', 'alps', 'alpine', 'alpha']
let g:off = 0
silent call feedkeys("A\<F5>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['', '', '', '', '', '', '', '', '', '', 'x'])
normal! G
let g:items = ['aa', 'ab', 'ac']
let g:off = 1
silent call feedkeys("A\<F5>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alps allow alter Alpha', 'alder alibi ally altar', 'al_x alt ALPS alphabetical_long_word_here', 'alloy always align alpha', 'alpine alert algae', '', '', '', '', '', '', '', '', '', '', '          AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>l\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpine ally alt algae', 'alert alphabetical_long_word_here almond alter', 'alder altar Alpha ALPS', 'allow always align', '', '', '', '', '', '', '', '', '', '', '', 'A'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>al\<F2>\<Up>\<Up>\<Up>\<F2>\<C-N>\<BS>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['almond alt al_x alps', 'alert', 'AL'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['algae alpine alphabetical_long_word_here alpha', 'alder almond', 'alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['almond alt ALPS algae', 'alibi alloy allow altar', 'alps align alpha', '', '', '', '', '', 'A'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>a\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter alt ally alphabetical_long_word_here', 'alibi almond altar alloy', 'algae alert alps Alpha', 'align alder allow always', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['algae alloy alt Alpha', 'alpine alert always ally', 'altar ALPS align allow', 'alder al_x alphabetical_long_word_here alpha', 'alter alibi almond alps', '          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>al\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['algae always alibi alter', 'ALPS allow alert altar', 'alt alpha alps ally', 'Alpha al_x alphabetical_long_word_here almond', 'alder align alloy alpine', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<F2>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>al\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['al_x alibi align alphabetical_long_word_here', 'allow alert always ALPS', 'ally alps alt altar', 'almond Alpha alpine', '', '', '', '', '                                                                  alp'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>al\<F2>\<Down>\<F2>\<Down>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpine alphabetical_long_word_here Alpha alder', 'alibi al_x alt always', 'alert align ALPS algae', 'altar almond alps alloy', 'allow alter', '', '', '', '          AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder ally alpine always', 'Alpha alps alphabetical_long_word_here alibi', 'alpha al_x algae alloy', 'align alt allow ALPS', 'altar almond alter', '                                                                          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['al_x alibi alter altar', 'alder', '                                                                  a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alibi always ally almond', 'alert alloy', 'a'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>al\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar almond al_x alphabetical_long_word_here', 'alert alloy Alpha alter', '                                                                  A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>l\<F2>\<Down>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder alert allow ALPS', 'alibi always algae al_x', 'alpine alloy almond alpha', '', '', '', '', '', '          alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder alibi alphabetical_long_word_here', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['almond altar alphabetical_long_word_here', '', 'AL'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-E>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-N>\<PageDown>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['allow alpha alibi align', 'ally alps almond alert', 'alter altar Alpha', 'a'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<F2>\<PageDown>\<PageUp>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert almond altar Alpha', 'alter alphabetical_long_word_here alps al_x', 'alloy ALPS alder allow', 'always ally align algae', 'alpine alpha alibi alt', '', '', '', '', '', '', '', '', '', '', '                                        AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert almond alter Alpha', 'alpha align allow alloy', 'alphabetical_long_word_here al_x altar', '', '', '', '', '', '', '', '', '', '', '', '', 'alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<F2>\<BS>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder alpine align al_x', 'alert alt alter', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>a\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter alpha alibi alloy', 'alert Alpha always align', 'alps alphabetical_long_word_here alpine alder', 'ALPS', '                                        alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-N>\<PageDown>\<F2>\<PageDown>\<PageUp>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert algae alt allow', 'Alpha ally alphabetical_long_word_here align', 'altar almond alpine alpha', 'ALPS al_x alloy alder', 'always alibi alter alps', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                  al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter altar allow alpine', 'alert al_x align always', 'alps alphabetical_long_word_here alloy ALPS', 'almond alt alpha', 'alp'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-L>\<F2>\<C-N>\<C-L>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alphabetical_long_word_here almond alps align', 'alloy alder alt Alpha', 'alpha ALPS alert always', 'alibi', '                                                                  a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['allow alpha altar always', 'Alpha ally almond algae', 'alter ALPS al_x alibi', 'alphabetical_long_word_here alpine alder alt', 'alloy', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<BS>\<F2>x\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder alibi alpine align', 'alpha almond ally altar', 'algae ALPS', '', '', '', '', '', '                                                                          AL'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>l\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha almond alert ALPS', 'al_x ally allow alps', 'always', '', '', '', '', '', '                                                                          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['almond alder ally alibi', 'alloy alpine altar ALPS', 'alert alt alphabetical_long_word_here alpha', 'always alter Alpha al_x', 'algae allow', '', '', '', '', '', '', '', '', '', '', '          al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy alder alter almond', 'always allow algae altar', 'alps alpha al_x', 'al'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['Alpha alphabetical_long_word_here always alloy', 'alibi alert alder', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy algae ALPS align', 'alphabetical_long_word_here alter alpine alibi', 'alt alder al_x ally', 'alps Alpha allow alert', 'altar always', '                                                                          a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<F2>al\<F2>\<C-Y>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter allow alt alpha', 'alps align al_x Alpha', 'always altar', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageUp>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ALPS alt alpha alter', 'al_x alloy algae always', 'almond allow alert alps', 'altar alibi ally Alpha', 'alphabetical_long_word_here alder align alpine', '', '', '', '                                                                  a'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>p\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['allow align ALPS alpha', 'algae alloy alpine altar', 'always almond alder alt', 'alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['align ALPS algae alert', 'always alphabetical_long_word_here Alpha altar', 'alpine alter alpha ally', 'alder alps al_x alibi', 'alloy allow', '', '', '', '                                                                  alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>p\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert align alpha allow', 'alder altar alloy algae', 'alibi', '', '', '', '', '', '', '', '', '', '', '', '', '                                        a'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['align alt alps alphabetical_long_word_here', 'alder alpha alert Alpha', 'algae alibi almond ally', 'allow alter alloy al_x', '                                        alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>al\<F2>\<Up>\<Up>\<Up>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alibi alphabetical_long_word_here almond ALPS', 'alder Alpha altar ally', 'alert alloy align alpine', 'alter al_x always alpha', 'allow', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                  a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alps ally Alpha alpha', 'alphabetical_long_word_here alibi alpine align', '                                                                  a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<BS>\<F2>\<C-N>\<BS>\<F2>l\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['al_x Alpha always alps', 'alter allow alt alert', 'align alibi alloy alpine', 'algae', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'alp'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert alt Alpha al_x', 'alpha algae align always', 'alps alloy', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar ally alloy alpine', 'alert alt Alpha alps', 'alter', '', '', '', '', '', '', '', '', '', '', '', '', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>al\<F2>\<C-N>\<BS>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['align alloy ally algae', 'alert', '                                                                          AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-L>\<F2>\<C-N>\<PageDown>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['always ally alps almond', 'alert alpha align alloy', 'alphabetical_long_word_here alpine alder ALPS', 'alter alt Alpha al_x', 'algae alibi altar', '', '', '', '', '', '', '', '', '', '', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>al\<F2>\<C-N>\<F2>\<Down>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alt allow alpine alert', 'alloy alphabetical_long_word_here algae altar', 'alder al_x Alpha alpha', 'alps', '', '', '', '', '                                                                  A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageUp>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy allow always alibi', 'alert alpha almond', '', '', '', '', '', '', '', '', '', '', '', '', '', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['algae alpha always ALPS', 'Alpha almond alphabetical_long_word_here altar', 'alder alter', '                                                                  A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>\<C-E>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder almond alibi alloy', 'Alpha alter ally alpha', 'al_x allow ALPS align', 'alphabetical_long_word_here alps alert always', 'algae alpine alt altar', '', '', '', '                                                                  al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>l\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['allow alloy altar al_x', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                  al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<C-E>\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert alder al_x alps', 'alt alphabetical_long_word_here ally alibi', 'alloy align', '                                        A'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['al_x alpine ALPS', '', '', '', '', '', '', '', '                                                                  a'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>p\<F2>al\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['algae alt alpha', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          al'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>l\<F2>\<C-N>\<PageDown>\<F2>\<PageDown>\<PageDown>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder alert align ally', 'almond alloy alps alpine', 'ALPS alibi alt alpha', 'al_x', '                                                                          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter alloy alert algae', 'alpine alt alibi align', 'al_x ally always alder', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alphabetical_long_word_here ALPS alert alpha', 'allow align al_x alt', 'almond ally alloy altar', 'alder always', '', '', '', '', '', '', '', '', '', '', '', '          AL'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter alt algae alps', 'alert always allow alloy', 'align altar Alpha', '                                                                          alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>p\<F2>\<Up>\<F2>\<Up>\<Up>\<Up>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert al_x alt alder', 'alloy alibi', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-L>\<F2>x\<F2>\<Up>\<Up>\<Up>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert altar allow ally', 'alpha algae alt alps', 'align alpine almond alloy', 'alibi alder', '', '', '', '', '          al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>a\<F2>\<Up>\<F2>\<PageDown>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar align alter always', 'al_x alder alps alpine', 'Alpha ALPS allow alibi', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alt allow almond alpine', 'always alpha altar algae', 'alter alloy Alpha align', 'alps alibi ally alder', 'alert alphabetical_long_word_here al_x ALPS', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>l\<F2>\<PageDown>\<PageUp>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ally almond alpine alpha', 'alder ALPS allow alter', 'alt alps Alpha alphabetical_long_word_here', 'altar alert always al_x', 'alibi algae alloy align', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert almond ally alpine', 'align alder allow alpha', '', '', '', '', '', '', '', '', '', '', '', '', '', 'AL'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Up>\<F2>\<C-N>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar align alt al_x', 'alder almond alloy allow', 'always alpine alibi alphabetical_long_word_here', 'ALPS', '                                                                          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha allow alert', '', '                                                                  a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alt Alpha alter alphabetical_long_word_here', 'align', '                                                                          AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<PageUp>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha alloy Alpha alter', 'alert allow alibi algae', 'alpine altar always ally', 'alps ALPS align alt', 'alphabetical_long_word_here al_x almond alder', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                  al'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder always al_x alpha', 'alloy almond align ALPS', 'algae Alpha alter alibi', 'alt allow alphabetical_long_word_here alert', 'alps ally altar alpine', '', '', '', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy alibi alter alt', 'alps alphabetical_long_word_here ALPS almond', 'altar algae Alpha alert', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                  A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['almond alter alps al_x', 'ally altar ALPS always', '', '', '', '', '', '', '                                        A'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ally align al_x Alpha', 'alps allow alder alpha', 'alibi alter alloy alert', 'alt always altar', 'A'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<PageUp>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alt alibi almond allow', 'alphabetical_long_word_here Alpha alpha alert', 'alter altar alder', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>x\<F2>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter align alibi alps', 'Alpha alert alder alpine', 'algae ally alloy alphabetical_long_word_here', 'alpha al_x altar', 'alp'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>\<C-Y>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert allow align Alpha', 'altar alt ALPS ally', 'alphabetical_long_word_here almond alpha al_x', 'always alibi algae alps', 'AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>x\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ALPS alt alps alert', 'alter al_x always alibi', 'algae alpine alloy altar', '          a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<F2>\<C-N>\<PageDown>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter ally alpine alloy', 'alder ALPS align altar', 'alt Alpha alert algae', 'alibi almond', '', '', '', '', '', '', '', '', '', '', '', '                                                                  A'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<Down>\<F2>\<C-P>\<C-P>\<F2>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['algae alter Alpha alphabetical_long_word_here', 'alder alt al_x ally', 'alpha alpine', '', '', '', '', '', '', '', '', '', '', '', '', '                                        al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ALPS align Alpha almond', 'alphabetical_long_word_here alpine always alloy', 'algae alpha alder alt', 'allow', '', '', '', '', '                                        al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-N>\<PageDown>\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder alter alibi alps', 'always almond algae allow', 'alert alpha altar ALPS', 'Alpha alpine align alt', 'alphabetical_long_word_here alloy ally al_x', '                                                                          a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['allow alphabetical_long_word_here alps always', 'alpine alt alibi', '', '', '', '', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy always ALPS allow', 'alder ally alps al_x', 'alpha alter almond alert', 'alphabetical_long_word_here alibi altar align', 'alt Alpha', '', '', '', '                                                                          A'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<PageUp>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alt altar algae alpha', 'alphabetical_long_word_here allow', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '          alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>\<PageDown>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['Alpha alpine align alphabetical_long_word_here', 'algae alder ALPS altar', 'alpha alloy alibi alter', 'ally', 'alp'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageUp>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar alter alpha always', 'alt almond alert alder', 'algae alloy ALPS al_x', 'alpine', '                                                                          a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['almond allow Alpha alder', 'al_x alloy ALPS alphabetical_long_word_here', 'altar alpha alps alpine', 'ally algae alert alter', 'alt always align', '', '', '', '          a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter alt alibi alder', 'algae allow alert ALPS', 'almond alloy alphabetical_long_word_here alps', 'alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<PageUp>\<F2>\<PageDown>\<PageDown>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy alpine alps ally', 'alpha algae alter align', 'allow always alibi alert', 'Alpha almond alder ALPS', 'alt altar alphabetical_long_word_here al_x', '', '', '', '', '', '', '', '', '', '', '          AL'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>l\<F2>\<C-P>\<F2>\<C-P>\<C-P>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar alt alps alloy', 'align always alert alphabetical_long_word_here', '                                                                  AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<F2>a\<F2>\<C-E>\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar ally ALPS alt', 'alert allow Alpha alloy', 'align always alter alps', 'almond alder alpha alpine', 'alphabetical_long_word_here', '', '', '', '', '', '', '', '', '', '', '                                        alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ALPS Alpha alt alter', 'almond', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'A'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alps allow al_x ALPS', 'alpha alter alder Alpha', 'ally almond', '', '', '', '', '', '          AL'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alibi almond alps allow', 'altar ALPS alpine alpha', 'align alphabetical_long_word_here alloy alt', 'alert alter algae Alpha', 'alder always', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alibi almond alphabetical_long_word_here alpine', 'always allow alloy al_x', 'alder alert alter algae', 'altar ALPS', '', '', '', '', '', '', '', '', '', '', '', '                                        a'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>a\<F2>\<C-N>a\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alibi alert Alpha alps', 'always al_x alpha', '', '', '', '', '', '', '                                                                  al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy almond ALPS alpha', 'alphabetical_long_word_here alibi always alert', '                                                                          a'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<PageDown>\<F2>x\<F2>\<BS>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['al_x alder alpha alps', 'ally alloy align alt', 'Alpha alibi algae altar', 'alter alphabetical_long_word_here alert almond', '', '', '', '', 'a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-L>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder alps al_x alpine', 'allow ally align alt', 'algae alpha alibi alert', 'alter almond always altar', 'ALPS alphabetical_long_word_here Alpha alloy', '          AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpine al_x almond algae', 'alps align ALPS Alpha', '                                        al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>al\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<BS>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ally alps alt align', 'allow algae alphabetical_long_word_here alder', 'alpha almond alibi ALPS', 'al_x alert', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['al_x alt alter alibi', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'A'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>al\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alphabetical_long_word_here alder alpine alibi', 'ally Alpha allow alter', 'alert alpha alloy ALPS', 'align always algae', '', '', '', '', '                                                                          al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Up>\<F2>\<PageDown>\<PageUp>\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['almond allow altar alter', 'Alpha alloy alert algae', 'alibi ally alphabetical_long_word_here align', 'always alpine al_x alder', 'alps ALPS alpha alt', '', '', '', '', '', '', '', '', '', '', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['always allow almond', '                                                                  a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['almond alps alphabetical_long_word_here alpine', 'alt alder alloy alpha', 'ally always alter allow', 'al_x ALPS Alpha align', 'alibi algae', 'A'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-L>\<F2>\<Up>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ALPS alert Alpha alphabetical_long_word_here', 'align alt alder alpine', 'almond alps alter altar', 'al_x allow alibi alloy', 'alpha algae ally always', 'a'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<C-E>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert align always alder', 'Alpha ally alpha altar', 'alt alps almond al_x', 'allow alloy alphabetical_long_word_here alibi', 'alpine algae', '          alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpine alibi algae alloy', 'almond Alpha alpha al_x', 'ALPS alt alert alphabetical_long_word_here', 'align alter alder ally', 'altar allow alps always', 'a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>a\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha alpine alter alder', 'alt almond align alibi', 'alps ally altar Alpha', 'alphabetical_long_word_here alloy alert always', 'a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<C-N>\<BS>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ALPS alloy alpha allow', 'alert alphabetical_long_word_here altar', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<F2>\<C-E>\<F2>\<C-P>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['always alter alder algae', 'a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>a\<F2>a\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alps align always alter', 'alder allow ALPS altar', 'ally', '', '', '', '', '', '', '', '', '', '', '', '', '          a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<PageDown>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpine alter al_x allow', 'align altar alphabetical_long_word_here alibi', 'alder alert alloy almond', 'always alt Alpha ALPS', 'ally alps', '                                                                          alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>l\<F2>\<C-N>\<BS>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ally alloy always alter', 'alder alpha al_x ALPS', 'alps alphabetical_long_word_here alibi almond', 'Alpha allow align algae', 'altar alert alt', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '          a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<F2>p\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['align alps allow Alpha', 'alert alpine always alloy', 'alder alt almond ally', 'algae alphabetical_long_word_here alpha al_x', 'alibi', '                                                                  alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-E>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder allow alter alloy', 'alibi alpha al_x alt', 'ALPS ally Alpha alps', 'altar alert alphabetical_long_word_here align', 'alpine almond always algae', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>a\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['al_x alert allow alpine', 'algae ally almond align', 'alphabetical_long_word_here', '', '', '', '', '', '', '', '', '', '', '', '', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<BS>\<F2>\<PageDown>\<F2>\<C-E>\<F2>p\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert alter alibi alphabetical_long_word_here', 'Alpha', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert alpine always altar', 'allow alt alter ally', 'alder alphabetical_long_word_here alibi alps', 'alloy ALPS algae', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          a'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<BS>\<F2>\<Up>\<Up>\<Up>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['almond align ALPS alpine', 'ally alibi', '', '', '', '', '', '', '', '', '', '', '', '', '', '          alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar ally alibi alloy', 'alter al_x', 'alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy almond ally alps', 'alpha alert ALPS al_x', 'algae alder alt', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '          AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>al\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['always alibi alpha alder', 'Alpha alpine allow alert', '                                                                          AL'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alibi al_x almond', '                                                                  A'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>p\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter alpha ALPS al_x', 'Alpha altar always alder', 'allow alibi alphabetical_long_word_here almond', 'ally alps align alt', 'alpine algae alloy alert', '', '', '', '', '', '', '', '', '', '', '                                        A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<BS>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alphabetical_long_word_here alloy alert Alpha', 'almond altar al_x alibi', 'align alpha alps always', '                                                                  al'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy algae alibi alder', 'alphabetical_long_word_here', '', '', '', '', '', '', '          a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['almond algae altar always', 'alpine ALPS alibi alloy', 'alps', '', '', '', '', '', '                                                                  al'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>p\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha allow al_x ALPS', '', '          AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<PageDown>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder altar alphabetical_long_word_here al_x', 'Alpha alpha alert allow', 'ally alpine alps algae', 'almond', '', '', '', '', '', '', '', '', '', '', '', 'alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<BS>\<F2>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy alpine alps alter', 'always algae', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        alp'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<Down>\<F2>\<Up>\<F2>\<C-P>\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar alibi alder alpine', 'ally alpha algae alphabetical_long_word_here', 'allow align', 'alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-E>\<F2>\<BS>\<F2>a\<F2>p\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpine alloy always ALPS', 'almond allow alphabetical_long_word_here align', 'algae ally alert alps', 'alt alter alpha alibi', 'al_x', '', '', '', '', '', '', '', '', '', '', '                                        a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['almond algae altar alpine', 'alibi alt alpha alter', 'ally', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>x\<F2>x\<F2>a\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder algae almond alphabetical_long_word_here', 'altar alpine ally alloy', 'always al_x alpha ALPS', 'Alpha alter alibi alps', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                  al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<C-N>\<C-L>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha ally alder alt', 'alter algae al_x align', 'ALPS altar alps alloy', 'always allow alibi Alpha', 'almond alpine alert alphabetical_long_word_here', '                                        alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<PageDown>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpine allow altar alpha', 'alloy ally ALPS algae', 'Alpha alps alphabetical_long_word_here alt', 'almond', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'A'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Up>\<F2>x\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alps alpine ALPS alibi', 'alert altar alter allow', 'algae align alphabetical_long_word_here ally', 'alder al_x Alpha always', 'alloy alt alpha almond', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<BS>\<F2>\<Up>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter alphabetical_long_word_here allow ALPS', 'align almond al_x alps', 'alloy always Alpha altar', '                                        a'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alphabetical_long_word_here Alpha ally al_x', 'alt alter alps always', 'almond alloy alder alert', 'align algae ALPS alpine', 'alibi altar', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alt always alloy ally', 'alpha alder al_x algae', 'altar alert', '                                                                  al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<F2>a\<F2>\<C-N>\<C-L>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar alpha ally alt', 'al_x almond allow algae', 'always', '', '', '', '', '', '', '', '', '', '', '', '', '          a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageUp>\<F2>\<C-N>\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar algae alert almond', 'alt al_x', '                                                                  AL'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>p\<F2>\<C-N>\<BS>\<F2>\<C-E>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder alps almond alibi', 'ALPS allow always alphabetical_long_word_here', 'al_x alloy align algae', 'al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Up>\<F2>\<C-P>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alt alibi align allow', 'alert alps alphabetical_long_word_here', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '          alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['align ALPS alpine alphabetical_long_word_here', 'alter alibi alpha alloy', 'always', '                                                                  alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['algae alter always ally', 'alpine alder almond altar', 'ALPS alt alloy alps', 'alibi', '                                                                  A'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>x\<F2>\<C-N>\<C-L>\<F2>\<Up>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alps alpha al_x alloy', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                  al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ALPS alphabetical_long_word_here ally allow', 'alter al_x alpine almond', 'alder align Alpha alibi', 'alert altar alps alloy', '                                                                  a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-L>\<F2>\<PageUp>\<F2>a\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpine allow Alpha alpha', 'align alps alt always', 'alphabetical_long_word_here algae ALPS alter', '                                                                          a'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ally altar alter algae', 'alt', '', '', '', '', '', '', '                                        al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Up>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alphabetical_long_word_here alt always alter', 'alloy alert algae alder', 'ALPS Alpha align almond', 'alpha alibi al_x allow', '          alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha alloy alder alter', 'allow al_x always', '          A'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-Y>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alps altar always alpha', 'ALPS alloy alter almond', 'alpine alder', '', '', '', '', '', '                                                                          a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>p\<F2>\<C-E>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alps ally al_x altar', '', '                                                                  alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy ALPS altar', '', '', '', '', '', '', '', '                                        a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<BS>\<F2>x\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert ALPS alder al_x', 'Alpha always alloy align', 'alphabetical_long_word_here almond algae alpha', 'alibi allow', '', '', '', '', 'al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['align alpha ally alps', 'alloy alert alphabetical_long_word_here alder', 'allow always al_x', '', '', '', '', '', '                                                                  alp'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>l\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar alder alert always', 'al_x algae almond alter', '', '', '', '', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alphabetical_long_word_here algae align', 'alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>a\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder altar alps alloy', 'alpine allow always algae', 'alibi alphabetical_long_word_here almond Alpha', 'align', '', '', '', '', 'AL'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha alt always alert', 'Alpha algae ALPS alloy', 'alphabetical_long_word_here al_x almond alder', '', '', '', '', '', 'al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>\<C-N>\<F2>al\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alibi alert always alpine', 'algae al_x', '                                                                          AL'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<PageUp>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy alder align always', 'alibi alpha al_x alert', 'allow alphabetical_long_word_here almond altar', 'alps ally alter algae', 'ALPS', '', '', '', '                                                                          A'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alphabetical_long_word_here ally alpha al_x', 'almond allow Alpha', '                                                                          alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert alloy alder Alpha', 'algae al_x ALPS allow', 'alpine always ally align', 'alt alps alibi alphabetical_long_word_here', 'altar almond alpha alter', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                  AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>\<C-N>a\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['always al_x altar alt', 'align ALPS alpine alter', 'alert allow alloy algae', 'alibi Alpha', '                                                                          al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>l\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alibi alps al_x alpha', 'allow alter Alpha altar', 'ally algae alphabetical_long_word_here', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>p\<F2>a\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['al_x Alpha altar alpine', 'allow ally alter alphabetical_long_word_here', 'alpha', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alt algae alloy alpha', 'ally align ALPS alder', 'alter altar alert Alpha', 'alps alpine alibi al_x', 'almond', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'AL'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageUp>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpine alter alloy almond', 'al_x allow alder alpha', 'ALPS alert alibi alt', 'Alpha altar alphabetical_long_word_here algae', 'always alps align ally', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '          alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ALPS ally allow alpine', 'al_x alpha alder alps', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                  AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Up>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['always align ALPS algae', 'alder alpha alert alphabetical_long_word_here', 'Alpha allow ally alter', 'alloy almond al_x altar', 'alps alt alibi', '', '', '', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<F2>l\<F2>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['algae align alpha allow', 'alibi', '', '', '', '', '', '', 'AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder altar Alpha almond', 'alps alt alloy algae', 'alpine always al_x ALPS', 'allow alter alibi ally', 'alert alpha', '', '', '', '', '', '', '', '', '', '', 'AL'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['al_x alpine ALPS altar', '', '', '', '', '', '', '', '                                                                  alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert align alps almond', 'alter al_x', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<BS>\<F2>\<PageUp>\<F2>al\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert ally allow alt', 'almond alloy alpha algae', 'alpine alibi Alpha alter', 'ALPS align alder alphabetical_long_word_here', 'AL'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageUp>\<F2>\<C-N>\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alibi alpha ally alert', 'alt allow', '                                                                          a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter alert align ally', 'alps alpine always al_x', 'alt ALPS allow Alpha', 'almond alibi alphabetical_long_word_here alpha', 'algae altar alder', '                                                                          a'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-L>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ALPS allow alps almond', 'altar al_x always', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '          al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['always alphabetical_long_word_here alps', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ALPS alibi al_x alter', 'alt always alphabetical_long_word_here algae', 'almond align alpine allow', 'AL'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['algae ALPS altar almond', 'al_x alphabetical_long_word_here alt always', 'align alpine alpha alert', 'alloy', '                                                                          al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alibi always align ally', 'altar al_x alphabetical_long_word_here almond', 'alder alps algae ALPS', 'alloy alter Alpha allow', 'alpha alt', '                                        A'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['align alibi alpha alpine', 'alder', 'AL'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['always algae al_x alphabetical_long_word_here', 'alpine alloy allow Alpha', 'alps ALPS alert', 'A'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['align alpine ALPS al_x', 'always algae alphabetical_long_word_here alder', 'Alpha ally', '', '', '', '', '', '                                                                          AL'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['algae Alpha always alpine', 'ally alphabetical_long_word_here alder alloy', 'allow alpha alert ALPS', 'alt alibi altar al_x', 'alps align alter almond', '                                                                  A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter always alpine', 'AL'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<PageDown>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alps always ALPS al_x', 'ally algae altar alert', '', '', '', '', '', '', '', '', '', '', '', '', '', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Up>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha alphabetical_long_word_here al_x algae', 'alpine Alpha allow alter', 'alps', '', '', '', '', '', '', '', '', '', '', '', '', 'AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>p\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha alphabetical_long_word_here alder always', 'altar almond alpine alibi', 'ALPS alps align alt', 'ally allow Alpha algae', 'al_x alter alert alloy', '', '', '', '                                                                  a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['Alpha al_x alter ALPS', 'alert', '                                                                          a'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['Alpha algae almond alder', 'alloy alert altar alibi', 'al_x alpha alps always', 'allow alpine ALPS alter', 'align alphabetical_long_word_here alt ally', '', '', '', '', '', '', '', '', '', '', '          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-L>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert alpha align Alpha', 'allow altar', 'alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['Alpha almond align', '', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>a\<F2>\<C-N>a\<F2>\<PageUp>\<F2>al\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['almond always align ally', 'alt alder alpha', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<PageDown>\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alibi algae altar alt', 'alpine align alder alpha', 'always al_x alter alps', 'ally ALPS almond alloy', 'allow alphabetical_long_word_here Alpha alert', '', '', '', '                                                                          a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alphabetical_long_word_here algae alt alert', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '          a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<BS>\<F2>\<C-N>\<C-L>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['al_x ALPS alpine allow', 'alder ally altar alter', 'Alpha alphabetical_long_word_here always align', 'alibi alloy alpha alt', 'alps algae', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                  al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<PageDown>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ally al_x algae always', 'alt alps alpine alder', 'alert alphabetical_long_word_here Alpha align', 'alibi ALPS altar alter', 'almond alpha', '          alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<C-P>\<F2>al\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ally ALPS alt', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-L>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder allow alphabetical_long_word_here altar', 'alert Alpha alpine algae', 'alloy al_x alps alibi', 'alter almond ALPS alt', 'alpha ally align always', 'a'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<BS>\<F2>\<C-N>a\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert alibi alphabetical_long_word_here allow', 'alt alder algae Alpha', 'almond ALPS alps alpine', 'alloy al_x align ally', 'alpha altar always alter', '                                                                  AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>al\<F2>\<C-Y>\<F2>\<C-P>\<C-P>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha ALPS alibi Alpha', 'alder ally alloy allow', 'align alert alt almond', 'alpine algae alter always', 'alps', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['almond alloy allow always', '', 'al'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<F2>al\<F2>\<C-Y>\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['align alter alert alpine', 'alloy alt algae al_x', 'alder alps almond ALPS', 'Alpha always', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '          AL'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert alt Alpha alphabetical_long_word_here', 'alder ally align always', 'alpine al_x almond alpha', 'allow altar alibi algae', 'alps alloy', '                                                                  alp'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter always alert alder', 'alpha alt ally alibi', 'ALPS alphabetical_long_word_here alloy Alpha', 'altar algae', 'alp'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['allow alt ALPS algae', 'altar alps alibi always', 'alpha al_x alpine ally', 'alter Alpha', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Up>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['Alpha alder alpha algae', 'alter alps align alt', 'alibi alphabetical_long_word_here ally almond', 'al_x alloy ALPS always', 'alpine allow altar alert', 'a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpine alt ally Alpha', 'alphabetical_long_word_here almond al_x align', 'always allow alps ALPS', 'alloy algae altar alder', 'alter alibi alpha alert', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ally alpha alert alpine', 'almond Alpha align alt', 'always alphabetical_long_word_here alibi alloy', 'altar ALPS algae al_x', 'alter allow alder alps', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                  a'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-N>\<PageDown>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ally alert almond alpha', 'allow alps al_x alpine', 'align', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                  AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['Alpha algae ALPS alt', 'align alibi alder', '                                                                          al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<F2>\<C-N>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alt ALPS allow alder', 'alps alpine alter alibi', 'alpha al_x Alpha alert', 'algae altar always almond', 'ally alloy alphabetical_long_word_here align', '', '', '', '', '', '', '', '', '', '', '                                                                          a'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<BS>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert alter align al_x', 'alphabetical_long_word_here always alder Alpha', 'alps ALPS algae alpha', 'altar alt almond ally', 'allow alpine alloy', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<F2>al\<F2>al\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ALPS altar alps algae', 'alloy ally alpha alpine', 'alphabetical_long_word_here alder align allow', 'always alter alert almond', 'al_x alt', 'AL'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-N>\<C-L>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['always alibi alpine al_x', 'alter allow', '                                                                          AL'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<PageUp>\<F2>\<C-N>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['al_x alpine alert algae', 'align altar ally alps', 'allow alpha alphabetical_long_word_here Alpha', 'alibi alt alder alloy', 'always almond alter ALPS', '', '', '', '', '', '', '', '', '', '', '                                                                          al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>l\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['align alps ALPS Alpha', 'alibi alphabetical_long_word_here al_x alloy', 'allow alert altar alter', 'always alpha alt alpine', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>al\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['allow align Alpha almond', 'alloy always alter altar', 'algae ALPS alps ally', 'alder', '                                                                  al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageUp>\<F2>\<PageDown>\<F2>x\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ally align alt algae', '', '                                                                          alp'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>x\<F2>\<C-N>a\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy alt Alpha always', 'ALPS alter alphabetical_long_word_here alder', 'alps algae al_x altar', 'allow alpha align alpine', 'alibi almond', '                                        AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar alter alpine alibi', 'alert algae al_x alder', 'alphabetical_long_word_here allow almond ALPS', 'always alpha alt Alpha', 'al'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alt alder allow alpha', 'alibi altar', '          alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-E>\<F2>\<PageDown>\<PageUp>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alt altar alder ALPS', 'alter', '                                        a'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<BS>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha align always alt', 'ALPS algae almond alter', 'alphabetical_long_word_here alibi allow Alpha', 'alloy alpine alps alder', 'alert altar ally', '          al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageUp>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter al_x alder almond', 'alloy', '                                                                          a'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>\<PageUp>\<F2>\<C-E>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha almond al_x allow', 'alder alps always alpine', 'ally Alpha algae alphabetical_long_word_here', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter altar alpine allow', 'alphabetical_long_word_here alps almond ALPS', 'al_x always', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alps align alt algae', 'Alpha', '                                                                  a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-L>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder allow alpine always', 'ALPS alt almond alpha', 'align algae altar alps', 'alert alter ally alibi', 'Alpha alphabetical_long_word_here alloy al_x', '', '', '', 'a'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-E>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert alibi always alps', 'alphabetical_long_word_here ALPS algae alpha', 'alpine al_x allow alloy', 'Alpha altar alter alder', 'align alt ally almond', '                                                                          al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ALPS algae alert Alpha', 'alpine', '', '', '', '', '', '', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alps Alpha alibi', '                                        AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Up>\<F2>p\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alibi alps algae alphabetical_long_word_here', 'alter alpha align alert', 'alt alpine allow ally', 'altar always al_x alloy', 'almond ALPS', '', '', '', '                                                                          alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Up>\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alps align alert alt', 'almond altar alpine always', 'alibi alloy allow alter', 'algae', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '          al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['allow alpine alphabetical_long_word_here', '', '', '', '', '', '', '', 'a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['always algae alt altar', 'ally al_x align allow', 'alphabetical_long_word_here alps alpine alloy', 'al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<PageUp>\<F2>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alps alter alloy Alpha', 'align algae alert alpine', 'alibi alt', 'a'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<F2>p\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter Alpha alpha algae', 'al_x alpine ally', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          A'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['algae alt alert al_x', 'ALPS almond alloy alpha', 'alder alps always altar', 'alpine align ally', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['al_x align alps alibi', 'alter alphabetical_long_word_here ally alert', 'alt alder', '                                                                  al'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-Y>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>p\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha alert alps alt', 'almond Alpha alter altar', 'al_x align alphabetical_long_word_here always', 'alder ALPS alloy allow', 'algae', '', '', '', '', '', '', '', '', '', '', 'alp'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>al\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpine alphabetical_long_word_here alibi alps', 'align algae alt almond', 'al_x ALPS alloy ally', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['al_x almond ally alder', 'alps', '', '', '', '', '', '', '', '', '', '', '', '', '', 'AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-N>\<BS>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ALPS alphabetical_long_word_here align alpine', 'allow alt alibi alder', 'ally almond alpha', '                                                                          al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ALPS algae alps alt', 'alder align always alpine', '          AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<BS>\<F2>\<PageDown>\<PageDown>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha align ally ALPS', 'altar algae alder alt', 'alibi alphabetical_long_word_here alpine alter', 'almond allow always alert', 'alps Alpha alloy al_x', '          a'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['allow alps algae altar', 'alt ally alphabetical_long_word_here almond', 'alloy align alibi alder', 'ALPS alpine alter alert', 'Alpha always', '                                                                  a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>x\<F2>\<Down>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert align alphabetical_long_word_here alloy', 'alder al_x allow alt', 'ally alpha always ALPS', 'almond alter alps altar', 'alibi Alpha', '                                                                          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<F2>\<C-Y>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder alter alibi almond', 'Alpha altar alloy ally', 'alps al_x align always', 'alphabetical_long_word_here alpine algae ALPS', 'alpha alt', 'AL'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-E>\<F2>a\<F2>p\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alphabetical_long_word_here alter alt always', 'alloy align alibi alert', 'alpine alps algae Alpha', 'ALPS almond alder allow', 'ally alpha', '', '', '', '          al'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy alpine alps ALPS', 'alt alter al_x align', 'alphabetical_long_word_here', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                  alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<PageDown>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<C-L>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alps alloy always allow', 'Alpha algae alphabetical_long_word_here alpha', 'ally alert ALPS almond', 'alpine alt alibi altar', 'alder al_x alter', 'A'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-E>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder alter altar alpha', 'alloy ALPS al_x alert', 'alps almond align allow', 'alibi alpine alt always', 'algae ally', 'alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<F2>al\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder alps almond Alpha', 'allow alert alt ally', 'always alpha alibi alter', 'align ALPS altar algae', '                                                                          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha align alps algae', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['allow al_x alder alps', 'alter alt alpine align', 'algae Alpha alert alpha', 'almond alphabetical_long_word_here ALPS alloy', 'alibi ally altar always', '          A'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>al\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha align alphabetical_long_word_here always', 'alloy alt Alpha ally', 'algae alpine alter alder', 'alert', '', '', '', '', '                                                                          al'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alps always align almond', 'alpha allow alder alt', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['always altar alibi Alpha', 'ALPS allow algae align', 'alps alloy alter alpine', 'alert alder alpha alphabetical_long_word_here', 'ally almond al_x alt', '', '', '', '', '', '', '', '', '', '', '                                                                          alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-E>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ally alpha alder', '                                        al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alt ally alpha always', 'ALPS alder alloy algae', 'allow alert alphabetical_long_word_here al_x', 'Alpha alps align alpine', 'alter altar alibi', '', '', '', '', '', '', '', '', '', '', 'alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<BS>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['allow alder altar alter', 'Alpha almond always alibi', 'al_x alphabetical_long_word_here ALPS algae', 'alps alloy alpine alert', 'alpha align ally alt', '                                        a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar almond allow ally', 'alt alert ALPS always', 'alibi Alpha', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['algae allow always alt', 'align alpha alps altar', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alps alert al_x', '', '                                        A'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<PageDown>\<F2>\<C-N>\<BS>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ALPS Alpha almond al_x', 'alloy alpha altar alert', 'alder algae alibi alps', 'alter allow alt align', 'always alpine ally alphabetical_long_word_here', 'alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['Alpha alibi almond ALPS', 'alphabetical_long_word_here alder alps al_x', 'alter alpine align algae', 'alpha always ally alloy', 'alt alert allow', '', '', '', '', '', '', '', '', '', '', '                                                                          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar alert alter alpine', 'ALPS alloy align alibi', '                                                                  a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>p\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['allow alder ALPS alphabetical_long_word_here', 'always alter Alpha almond', 'ally al_x altar alloy', 'alt alpine algae alert', 'alps', 'AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['align alpine algae altar', 'alpha Alpha', '                                                                          AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<PageDown>\<F2>x\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alibi alps al_x allow', 'alert alpha almond ally', 'alter alphabetical_long_word_here alder always', 'alloy alt align altar', 'alpine ALPS', '', '', '', '', '', '', '', '', '', '', '                                                                  al'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<PageDown>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ally align Alpha almond', 'alt alter alloy alps', 'alphabetical_long_word_here always al_x alpha', '', '', '', '', '', '          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ALPS alps alert alibi', 'alphabetical_long_word_here al_x allow ally', 'always alder Alpha altar', 'algae almond', '                                        al'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<Up>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar ALPS algae al_x', 'alps alt alert', '', '', '', '', '', '', '', '', '', '', '', '', '', '          al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ally alpha alert altar', 'align ALPS alder', '          alp'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['Alpha alt allow alpine', 'ALPS algae alpha alert', 'alder alter almond always', 'alibi altar alphabetical_long_word_here align', 'alloy al_x ally alps', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<BS>\<F2>\<C-P>\<C-P>\<F2>\<C-N>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,longest
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder alpha alloy al_x', 'alter altar align alt', 'alphabetical_long_word_here ALPS Alpha almond', 'allow always ally alibi', 'alps alpine algae alert', '                                                                  AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<C-N>\<BS>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['allow ally alibi always', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'AL'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-E>\<F2>\<Up>\<F2>\<C-N>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alibi almond alloy alt', 'alder ALPS ally altar', 'alter alpine al_x allow', 'alps alert alpha', '', '', '', '', '', '', '', '', '', '', '', 'alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy ALPS alder algae', 'alps alpha', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<C-P>\<F2>\<C-P>\<C-P>\<F2>\<C-E>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alt algae alpine ally', 'al_x altar alpha alibi', '', '', '', '', '', '', '                                                                          al'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>x\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=30
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder alpine allow alpha', 'al_x align Alpha ally', 'almond altar alloy algae', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                          a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<F2>\<C-N>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ALPS always align alpha', 'alpine alphabetical_long_word_here al_x altar', 'algae alert ally alps', 'Alpha alder alloy almond', 'allow alter', '          alp'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>x\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['algae alpha ALPS align', 'alpine alert alibi', '          AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy always algae alps', 'allow al_x align almond', 'alert alpha altar Alpha', 'alt alter alpine alibi', 'alphabetical_long_word_here ally ALPS alder', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>a\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alphabetical_long_word_here allow alt algae', 'ally alibi', '                                                                  A'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpine allow alert alloy', 'al_x alibi ally altar', 'almond algae alphabetical_long_word_here alder', 'align alt ALPS always', 'Alpha alps alpha', 'AL'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set shm+=c
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alps al_x alpha allow', 'alphabetical_long_word_here always alert ALPS', 'Alpha algae alibi alter', 'alt alder altar alpine', '          A'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>x\<F2>\<C-N>\<PageDown>\<F2>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['almond alpha alder allow', 'algae alt altar always', 'alloy alibi alter alps', 'ALPS alert alphabetical_long_word_here', '          al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alibi alpha ALPS always', 'Alpha alps altar', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '          alp'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alibi ALPS algae alder', 'alpha ally al_x alt', 'alert altar', 'al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-L>\<F2>\<PageUp>\<F2>\<PageDown>\<PageUp>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert always ALPS alter', 'ally align alibi alpine', 'alt alloy almond alder', 'al_x allow Alpha altar', 'AL'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-E>\<F2>\<PageDown>\<PageDown>\<F2>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['algae allow almond alpine', 'always alphabetical_long_word_here Alpha al_x', 'alder alps alt', '                                                                          a'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=3
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert algae al_x alphabetical_long_word_here', 'ALPS', '', '', '', '', '', '', '          AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha alloy alibi alpine', 'allow always alter altar', 'alps ALPS algae al_x', 'A'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alphabetical_long_word_here align alt ally', 'altar alter alpine allow', 'alibi algae always', '', '', '', '', '', '                                        AL'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ally alert ALPS alps', 'align alphabetical_long_word_here alloy alibi', 'al_x alter always alpine', 'allow alder', 'A'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar ALPS al_x alloy', 'alter alpine allow almond', 'alt alibi algae alpha', 'alder alphabetical_long_word_here always ally', 'align alps alert Alpha', '', '', '', '', '', '', '', '', '', '', '                                        alp'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['align alder algae allow', 'ALPS alibi altar alpine', 'almond Alpha alpha alps', 'alt alphabetical_long_word_here', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                                                  al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>p\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy always alpha al_x', 'almond alt alder alert', 'altar Alpha allow ally', 'alphabetical_long_word_here alpine alps alter', 'alibi align ALPS algae', '          al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['almond alt alpine Alpha', 'align alder alphabetical_long_word_here alloy', 'al_x alert alps ALPS', 'always algae alter alibi', 'alpha altar', '', '', '', '                                                                          alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<PageDown>\<F2>\<C-E>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['ally ALPS alpine allow', 'alibi al_x alpha algae', 'almond Alpha always alert', 'alter', 'alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alphabetical_long_word_here Alpha alpine alter', 'alps alibi always alder', 'ALPS alpha alt al_x', 'almond altar ally alloy', 'allow alert', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpine Alpha alpha alps', 'alphabetical_long_word_here alder alert algae', 'always alt align alloy', 'al_x allow alter alibi', 'ally', '                                        A'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder altar algae always', 'ALPS allow align alt', '', '', '', '', '', '', '                                                                  AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>l\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar al_x allow ALPS', 'Alpha alert alpine alphabetical_long_word_here', '', '', '', '', '', '', '                                                                          A'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<PageDown>\<PageDown>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['Alpha alps alter ALPS', 'allow alpine align altar', 'algae al_x alpha alibi', 'ally alt alder alloy', '          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-P>\<C-P>\<F2>\<C-E>\<F2>\<C-P>\<F2>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['align alt algae always', 'alpha alder altar allow', 'ALPS alibi alert alps', 'alloy almond al_x Alpha', 'alphabetical_long_word_here ally alter alpine', 'al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<F2>\<C-N>a\<F2>\<C-N>\<BS>\<F2>\<C-N>\<C-L>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumwidth=1
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpine Alpha alibi alphabetical_long_word_here', 'alder alps allow alpha', 'alloy al_x alter always', 'altar align alert ally', 'ALPS', '                                                                  AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['always ally ALPS alphabetical_long_word_here', 'al_x alter alpha algae', '', '', '', '', '', '', '', '', '', '', '', '', '', '                                        a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpha align algae allow', 'alpine always almond alt', 'Alpha alloy alder alert', 'alps ALPS alibi altar', 'alter alphabetical_long_word_here', '          A'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<C-N>\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>x\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nu
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['Alpha alt ally alert', 'algae alter', 'a'])
normal! G
let g:items = []
let g:off = 2
silent call feedkeys("A\<C-N>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set nowrap
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['almond ALPS alibi algae', 'Alpha alpha alder alt', 'alert alps align allow', 'altar ally alloy alpine', 'alter al_x always alphabetical_long_word_here', '', '', '', '', '', '', '', '', '', '', '          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<PageDown>\<F2>\<Up>\<Up>\<Up>\<F2>p\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set noshowmode
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['allow alpine always algae', 'ALPS alder ally alphabetical_long_word_here', 'alert alter alt altar', 'al_x Alpha align alpha', 'almond alloy alps', '', '', '', '', '', '', '', '', '', '', '                                        AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-Y>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>\<BS>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['altar alps al_x alloy', 'Alpha algae always alpine', 'alder alpha ally almond', 'align', '', '', '', '', '', '', '', '', '', '', '', 'A'])
normal! G
let g:items = []
let g:off = 1
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alphabetical_long_word_here almond alder alpha', 'al_x allow always ally', 'Alpha alert alibi ALPS', 'alps alter align alloy', 'altar algae alt alpine', 'A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['Alpha alpha alt almond', 'altar alibi align alphabetical_long_word_here', 'alder alter ally al_x', 'ALPS algae alps', '          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>\<C-P>\<C-P>\<F2>\<Up>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert alt alphabetical_long_word_here al_x', 'align alder alpha Alpha', 'ALPS', '', '', '', '', '', '                                                                  alp'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>a\<F2>\<C-P>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alloy alpha ALPS alps', 'al_x always allow alpine', 'align', '                                        AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<Down>\<Down>\<Down>\<Down>\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ls=2
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alpine Alpha al_x alloy', '', '', '', '', '', '', '', 'AL'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Down>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['almond al_x always allow', 'algae alter ally alpha', 'alder alt alloy', 'al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>a\<F2>\<BS>\<F2>\<C-P>\<C-P>\<C-P>\<C-P>\<F2>p\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alphabetical_long_word_here alert always alibi', 'alpine alter ally alloy', 'a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-N>\<PageDown>\<F2>\<C-E>\<F2>\<C-Y>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menuone,noinsert
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alder always alibi Alpha', 'alphabetical_long_word_here allow alt almond', 'align alps ally alter', 'ALPS', 'al'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<Up>\<Up>\<Up>\<F2>\<C-Y>\<F2>\<Up>\<F2>\<BS>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set cot=menu,noselect
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['align alibi ALPS Alpha', 'alloy algae alert alder', '          a'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-P>\<F2>\<C-N>\<C-N>\<C-N>\<F2>p\<F2>\<C-N>a\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set pumheight=6
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alter alphabetical_long_word_here alloy ALPS', 'alps al_x alpha Alpha', 'alt ally alibi altar', 'almond algae align alder', '          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>l\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
"---
set nonu noru nosc
set ic
let g:all = []
function! Cf(startoff) abort
  call complete(col('.') - a:startoff, g:items)
  return ''
endfunction
function! Dump() abort
  redraw
  let seen = {}
  let out = []
  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}
  let p = pum_getpos()
  if !empty(p)
    let c = float2nr(p.col)
    let s0 = c > 0 ? c - 1 : 0
    let e0 = s0 + float2nr(p.width) + (c > 0) + (p.scrollbar ? 1 : 0) - 1
    for r in range(float2nr(p.row) + 1, float2nr(p.row) + float2nr(p.height))
      let t = '' | let a = ''
      for k in range(s0 + 1, e0 + 1)
        let t .= screenstring(r, k)
        let a .= (k == e0 + 1 - (p.scrollbar ? 1 : 0) && screenstring(r, k) == '>') ? 'T' : Att(screenattr(r, k))
      endfor
      call add(out, t . '|' . a)
    endfor
  endif
  call add(g:all, out)
endfunction
inoremap <F2> <Cmd>call Dump()<CR>
inoremap <F3> <C-R>=Cf(g:off)<CR>
inoremap <F5> <Cmd>call Cf(g:off)<CR>
call setline(1, ['alert allow alpha always', 'ALPS alter ally align', 'algae Alpha alphabetical_long_word_here alps', '          A'])
normal! G
let g:items = []
let g:off = 0
silent call feedkeys("A\<C-N>\<F2>\<C-Y>\<F2>a\<F2>\<C-N>\<C-N>\<C-N>\<C-N>\<C-N>\<F2>\<Esc>", 'xt')
echo g:all getline(1, '$') col('.')
